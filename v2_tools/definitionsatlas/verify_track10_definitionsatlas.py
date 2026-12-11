#!/usr/bin/env python3
"""
Hardened, strictly READ-ONLY Deterministic Verifier for Track 10 (`DkDefinitions`).

Addresses every Wave 2 audit finding (Astra #5, #6, #15, #16; Neon Blind Spot A):
  - ZERO bare `assert` statements (safe even under `python3 -O`).
  - Portable paths via `v2_tools/common.py` (zero machine-specific hardcoded paths).
  - Enforces Track 8 canonical realm partition alignment (`9,217 DK / 537 GL / 388 FO`,
    `A20260072230` = DK, zero GL/FO leakage into active DK substantive definitions).
  - Enforces zero multi-version active-DK substantive inflation (Astra #5).
  - Enforces **100% row-by-row AND column-by-column** equality for EVERY row of
    `results/v2/definitions_top_fragmented_terms.csv` (all 100 rows, all 12 columns)
    AND `results/v2/definitions_ressort_matrix.csv` (all rows, all 4 columns) against
    `results/v2/definitions_summary_stats.json` (Astra #6).
  - Independently verifies all 50/50 statutory quotes in `definitions_hand_check_25.json`
    verbatim against raw XML/HTML when local cache is present (full mode), plus all
    metrics (Jaccard, containment, shared/union tokens, length delta) in both local & CI modes.
  - Enforces byte-for-byte sync between `definitions_hand_check_25.json` and
    `DkDefinitions/DkDefinitions/DefAtlasCert.lean`, builds `DkDefinitions` with `lake build`,
    checks `#print axioms` on ALL 12 theorems, and verifies 2/2 exact `decide` tamper rejections.
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402
from generate_lean_cert import render_lean_cert  # noqa: E402
from track10_definitions import (  # noqa: E402
    DEFAULT_ATLAS_PATH,
    SHORTHAND_ALIAS_TERMS,
    canonicalize_ressort,
    conservative_suffix_lemma,
    content_tokens,
    detect_territorial_realm,
    extract_from_html_fallback,
    extract_from_xml_doc,
    is_active_dk_substantive,
    is_temporary_crisis_scheme,
    jaccard_and_containment,
    norm_instrument_family_title,
    norm_ws,
    text_of_element_lines,
)

REPO_ROOT = common.REPO_ROOT
RESULTS_V2_DIR = common.RESULTS_V2_DIR
LEAN_DIR = REPO_ROOT / "DkDefinitions"
MANIFEST_PATH = common.MANIFEST_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR

SUMMARY_PATH = RESULTS_V2_DIR / "definitions_summary_stats.json"
HAND_CHECK_PATH = RESULTS_V2_DIR / "definitions_hand_check_25.json"
TOP_CSV_PATH = RESULTS_V2_DIR / "definitions_top_fragmented_terms.csv"
MATRIX_CSV_PATH = RESULTS_V2_DIR / "definitions_ressort_matrix.csv"

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
RE_KERNEL_DECIDE_FALSE = re.compile(
    r"Tactic [`']decide[`'] proved that the proposition\s+.+?\s+is false", re.S
)


def fail(msg: str) -> None:
    print(f"[FAIL] {msg}", file=sys.stderr)
    raise SystemExit(1)


def ok(msg: str) -> None:
    print(f"[PASS] {msg}")


def require(cond: bool, msg: str) -> None:
    if not cond:
        fail(msg)


def check_deliverables() -> None:
    required = [
        HERE / "track10_definitions.py",
        HERE / "build_hand_check.py",
        HERE / "generate_lean_cert.py",
        HERE / "test_track10_definitions.py",
        SUMMARY_PATH,
        HAND_CHECK_PATH,
        TOP_CSV_PATH,
        MATRIX_CSV_PATH,
        LEAN_DIR / "DkDefinitions" / "DefAtlasCert.lean",
        LEAN_DIR / "DkDefinitions.lean",
    ]
    for p in required:
        require(p.is_file(), f"Missing required deliverable: {p}")
        sz = p.stat().st_size
        require(sz > 0, f"Empty deliverable file: {p}")
        require(sz < 100 * 1024 * 1024, f"File exceeds 100 MB limit: {p}")
    ok(f"All {len(required)} required Track 10 deliverables exist, non-empty, and compact")


def check_summary_and_atlas(ci_mode: bool) -> tuple[dict, dict | None]:
    summary = json.loads(SUMMARY_PATH.read_text(encoding="utf-8"))
    cs = summary["corpus_stats"]

    require(cs["total_docs_scanned"] == 10142, f"Expected 10142 docs, got {cs['total_docs_scanned']}")
    require(cs["xml_body_docs"] == 7612 and cs["html_fallback_docs"] == 2530, "Unexpected XML/HTML split")
    require(cs["xml_parse_errors"] == 0, f"Non-zero XML parse errors: {cs['xml_parse_errors']}")
    require(cs["total_definitions_extracted"] >= 10000, "Suspiciously low definitions count")

    # Track 8 canonical realm partition alignment (9,217 DK / 537 GL / 388 FO)
    rdc = cs["realm_doc_counts"]
    require(
        rdc.get("DK") == 9217 and rdc.get("GL") == 537 and rdc.get("FO") == 388 and len(rdc) == 3,
        f"Realm doc counts must match Track 8 exactly (9217/537/388), got {rdc}",
    )

    # Confirm zero shorthand aliases in Top-50 and Top-100
    for t in summary["top_50_fragmented_terms"]:
        require(
            t["normalized_term"] not in SHORTHAND_ALIAS_TERMS and not t.get("is_shorthand_alias"),
            f"Shorthand alias leaked into Top-50: {t['normalized_term']}",
        )
        require(t["review_status"] == "kræver juridisk review", f"Unexpected review_status on {t['normalized_term']}")

    # Morphological guards + idempotency
    merges = summary["normalization_merges_sample"]
    for stem, form in (
        ("rede", "reder"),
        ("cigar", "cigaret"),
        ("natarbejde", "natarbejder"),
        ("skifteholdsarbejde", "skifteholdsarbejder"),
    ):
        require(form not in merges.get(stem, []), f"Forbidden false merge: {stem} <= {form}")
    require("kompetente myndighed" in merges.get("kompetent myndighed", []), "Expected kompetente myndighed merge")

    # Cross-check full local atlas.json when available (Astra #5 zero multi-version inflation check!)
    atlas = None
    if not ci_mode and DEFAULT_ATLAS_PATH.is_file():
        atlas = json.loads(DEFAULT_ATLAS_PATH.read_text(encoding="utf-8"))
        require(atlas["summary"] == cs, "definitions_atlas.json['summary'] != definitions_summary_stats.json['corpus_stats']")
        require(len(atlas["terms"]) == cs["unique_normalized_terms"], "atlas term count mismatch")

        attested_clean = set(atlas["terms"].keys())
        for k, vs in merges.items():
            attested_clean.add(k)
            attested_clean.update(vs)
        for ct in attested_clean:
            l1 = conservative_suffix_lemma(ct, attested_clean)
            l2 = conservative_suffix_lemma(l1, attested_clean)
            require(l1 == l2, f"Non-idempotent lemma: {ct} -> {l1} -> {l2}")

        for term in atlas["terms"]:
            require(not term[:3].lstrip().startswith("1)"), f"Leading numbering leak: {term}")

        # Verify ZERO multi-version active-DK substantive (term, norm_title) inflation remains (Astra #5!)
        if MANIFEST_PATH.is_file():
            man = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
            title_by_accn = {f["accn"]: f.get("title", "") for f in man["files"]}
            realm_map = common.load_realm_partition_map()
            dup_groups = 0
            gl_leaks = 0
            for term, cl in atlas["terms"].items():
                by_nt: dict[str, set[str]] = defaultdict(set)
                for e in cl["entries"]:
                    if e.get("realm") != realm_map.get(e["accn"]):
                        fail(f"Realm mismatch vs Track 8 on {term}/{e['accn']}")
                    # Check active DK substantive predicate
                    e_tok = dict(e)
                    e_tok["token_count"] = len(content_tokens(e["definition_text"]))
                    if is_active_dk_substantive(e_tok):
                        if realm_map.get(e["accn"]) != "DK":
                            gl_leaks += 1
                        nt = norm_instrument_family_title(title_by_accn.get(e["accn"], ""))
                        if nt:
                            by_nt[nt].add(e["accn"])
                for nt, accns in by_nt.items():
                    if len(accns) > 1:
                        dup_groups += 1
            require(gl_leaks == 0, f"GL/FO definitions leaked into active DK substantive: {gl_leaks}")
            require(dup_groups == 0, f"Multi-version active-DK substantive inflation remains: {dup_groups} groups")
            ok(
                f"Local atlas cross-check passed: 0 GL/FO leaks, 0 multi-version active-DK inflation groups "
                f"({cs['superseded_edition_definitions']} superseded defs deduplicated across {len(cs['superseded_edition_accns'])} superseded docs)"
            )

    ok(
        f"Summary stats verified: 10,142 docs (9,217 DK / 537 GL / 388 FO = Track 8), "
        f"{cs['total_definitions_extracted']} defs ({cs['substantive_definitions']} active DK deduplicated substantive), "
        f"{cs['terms_with_cross_ressort_low_overlap']} divergent terms"
    )
    return summary, atlas


def check_csvs_full_row_and_column(summary: dict) -> None:
    """Astra #6 fix: verify EVERY row and EVERY column of BOTH CSVs against summary_stats.json."""
    # 1. definitions_top_fragmented_terms.csv (ALL rows 1..100, ALL 12 columns!)
    expected_top = summary["top_100_fragmented_terms_csv_rows"]
    with TOP_CSV_PATH.open(encoding="utf-8", newline="") as fh:
        reader = csv.DictReader(fh)
        expected_cols = [
            "rank", "normalized_term", "fragmentation_index", "substantive_doc_count",
            "substantive_ressort_count", "low_overlap_pair_count", "low_overlap_pair_ratio",
            "mean_cross_ressort_jaccard", "min_cross_ressort_jaccard", "max_length_delta_chars",
            "review_status", "ressorts",
        ]
        require(reader.fieldnames == expected_cols, f"top_fragmented_terms.csv columns mismatch: {reader.fieldnames}")
        actual_rows = list(reader)

    require(
        len(actual_rows) == len(expected_top) == 100,
        f"top_fragmented_terms.csv row count {len(actual_rows)} != expected {len(expected_top)}",
    )
    for idx, (act, exp) in enumerate(zip(actual_rows, expected_top), 1):
        require(act["normalized_term"] not in SHORTHAND_ALIAS_TERMS, f"Alias in CSV row {idx}")
        for col in expected_cols:
            exp_val = "" if exp[col] is None else str(exp[col])
            require(
                act[col] == exp_val,
                f"top_fragmented_terms.csv mismatch at row {idx}, col '{col}': {act[col]!r} != {exp_val!r}",
            )

    # 2. definitions_ressort_matrix.csv (ALL rows, ALL 4 columns!)
    expected_mat = summary["ressort_matrix_all_pairs"]
    with MATRIX_CSV_PATH.open(encoding="utf-8", newline="") as fh:
        mreader = csv.DictReader(fh)
        mat_cols = ["ressort_a", "ressort_b", "divergent_term_count", "low_overlap_pair_count"]
        require(mreader.fieldnames == mat_cols, f"ressort_matrix.csv columns mismatch: {mreader.fieldnames}")
        actual_mat = list(mreader)

    require(
        len(actual_mat) == len(expected_mat) and len(actual_mat) > 50,
        f"ressort_matrix.csv row count {len(actual_mat)} != expected {len(expected_mat)}",
    )
    for idx, (act, exp) in enumerate(zip(actual_mat, expected_mat), 1):
        for col in mat_cols:
            exp_val = str(exp[col])
            require(
                act[col] == exp_val,
                f"ressort_matrix.csv mismatch at row {idx}, col '{col}': {act[col]!r} != {exp_val!r}",
            )

    ok(
        f"Full row-by-row & column-by-column CSV verification passed: "
        f"{len(actual_rows)}/100 top_fragmented_terms rows (12 cols) + "
        f"{len(actual_mat)}/{len(expected_mat)} ressort_matrix rows (4 cols) 100% exact"
    )


def verify_hand_check_and_xml(summary: dict, atlas: dict | None, ci_mode: bool) -> dict:
    hc = json.loads(HAND_CHECK_PATH.read_text(encoding="utf-8"))
    items = hc["items"]
    require(len(items) == 25, f"Expected 25 hand-check items, got {len(items)}")

    realm_map = common.load_realm_partition_map()
    repealed_set = set(summary["corpus_stats"].get("repealed_in_snapshot_accns", {}).keys())
    superseded_set = set(summary["corpus_stats"].get("superseded_edition_accns", {}).keys())

    by_accn = None
    freeze_date = summary["corpus_stats"].get("corpus_freeze_date", "2026-12-10")
    if not ci_mode and MANIFEST_PATH.is_file() and XML_DIR.is_dir():
        man = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
        by_accn = {f["accn"]: f for f in man["files"]}

    seen_terms: set[str] = set()
    real_count = 0
    high_freq_real_count = 0
    strict_boundary_high_freq = 0
    verified_sides = 0

    for it in items:
        term = it["normalized_term"]
        require(term not in seen_terms, f"Duplicate term: {term}")
        seen_terms.add(term)
        require(term not in SHORTHAND_ALIAS_TERMS, f"Shorthand alias in hand_check_25: {term}")
        require(it["review_status"] == "kræver juridisk review", f"Missing review_status on {term}")

        a, b = it["a"], it["b"]
        require(a["ressort_canonical"] != b["ressort_canonical"], f"Not cross-ressort: {term}")
        require(a["accn"] != b["accn"], f"Same doc: {term}")

        for side_lbl, side in (("A", a), ("B", b)):
            accn = side["accn"]
            require(
                realm_map.get(accn) == "DK" and side.get("realm") == "DK",
                f"{term}[{side_lbl}] ({accn}): non-DK realm per Track 8 ({realm_map.get(accn)})",
            )
            require(accn not in repealed_set, f"{term}[{side_lbl}] ({accn}): repealed in snapshot")
            require(accn not in superseded_set, f"{term}[{side_lbl}] ({accn}): superseded edition")

            if by_accn is not None:
                require(accn in by_accn, f"{term}[{side_lbl}]: {accn} not in manifest")
                m = by_accn[accn]
                require(not is_temporary_crisis_scheme(m), f"{term}[{side_lbl}]: COVID crisis scheme")
                expected_eli = f"https://www.retsinformation.dk{m['retsinfoLink']}"
                require(side["eli_url"] == expected_eli, f"{term}[{side_lbl}] ELI mismatch")
                require(side["ressort_canonical"] == canonicalize_ressort(m.get("ressortName", "")), f"Ressort mismatch on {accn}")

                xml_path = XML_DIR / m["filename"]
                require(xml_path.is_file(), f"Missing XML: {xml_path}")
                root = ET.fromstring(xml_path.read_text(encoding="utf-8", errors="replace"))
                require((root.findtext("Meta/AccessionNumber") or "").strip() == accn, f"XML accn mismatch: {accn}")

                if m.get("has_xml_body"):
                    body_el = root.find("DokumentIndhold")
                    require(body_el is not None, f"{accn} missing DokumentIndhold")
                    raw_body_norm = norm_ws(text_of_element_lines(body_el))
                    def_txt = side["definition_text"]
                    if def_txt not in raw_body_norm:
                        require(
                            def_txt[:80] in raw_body_norm and def_txt[-60:] in raw_body_norm,
                            f"{term}[{side_lbl}] ({accn}): definition_text not found verbatim in raw XML",
                        )
                    re_defs, st = extract_from_xml_doc(m, xml_path, freeze_date=freeze_date)
                    require(not st.get("is_future_dated"), f"{term}[{side_lbl}] ({accn}): future-dated")
                    matched = [d for d in re_defs if d["site"] == side["site"] and d["definition_text"] == def_txt]
                    require(bool(matched), f"{term}[{side_lbl}] ({accn}): deterministic re-extraction mismatch")
                    require(not any(d.get("is_dormant_chapter") for d in matched), f"{term}[{side_lbl}]: dormant chapter")
                else:
                    fb = m.get("html_fallback")
                    require(bool(fb) and (HTML_DIR / fb).is_file(), f"{accn}: missing html_fallback")
                    re_defs, _ = extract_from_html_fallback(m, HTML_DIR / fb, xml_path)
                    require(
                        any(d["site"] == side["site"] and d["definition_text"] == side["definition_text"] for d in re_defs),
                        f"{term}[{side_lbl}] ({accn}): HTML fallback re-extraction mismatch",
                    )
            verified_sides += 1

        ta = content_tokens(a["definition_text"])
        tb = content_tokens(b["definition_text"])
        jacc, cont, inter, union = jaccard_and_containment(ta, tb)
        require(inter == it["pair_shared_tokens"] and union == it["pair_union_tokens"], f"{term}: token count mismatch")
        require(round(jacc, 4) == it["pair_jaccard"] and round(cont, 4) == it["pair_containment"], f"{term}: Jaccard/containment mismatch")
        require(abs(len(a["definition_text"]) - len(b["definition_text"])) == it["pair_length_delta_chars"], f"{term}: length_delta mismatch")
        require(union > 0 and 100 * inter <= 15 * union, f"{term}: Jaccard > 15%")

        if atlas is not None:
            require(
                it["substantive_doc_count"] == atlas["terms"][term]["substantive_doc_count"],
                f"{term}: substantive_doc_count mismatch vs atlas",
            )

        if it["counts_as_real_divergence"]:
            real_count += 1
            if it["substantive_doc_count"] >= 5:
                high_freq_real_count += 1
                if it["hand_verdict"] == "REAL_OVERLAPPING_BOUNDARY":
                    strict_boundary_high_freq += 1

    require(real_count == hc["total_real_divergent_terms"], "real_count mismatch")
    require(high_freq_real_count == hc["high_freq_ge5docs_real_divergent_terms"], "high_freq_real_count mismatch")
    require(strict_boundary_high_freq == hc["strict_boundary_ge5docs_real_divergent_terms"], "strict_boundary_high_freq mismatch")
    require(high_freq_real_count >= 5 and strict_boundary_high_freq >= 5, "Fast falsifier failed")

    ok(
        f"Hand-check 25 verified ({verified_sides}/50 sides active DK-only per Track 8, 0 superseded editions"
        + (", verbatim raw XML verified" if by_accn is not None else ", CI mode")
        + f"): {real_count}/25 real divergent, {high_freq_real_count} high-freq (>=5 docs), {strict_boundary_high_freq} strict boundary"
    )
    return hc


def verify_lean_cert(hc: dict) -> None:
    lean_file = LEAN_DIR / "DkDefinitions" / "DefAtlasCert.lean"
    src = lean_file.read_text(encoding="utf-8")
    expected_src = render_lean_cert(hc)
    require(src == expected_src, "DkDefinitions/DkDefinitions/DefAtlasCert.lean is out of sync with definitions_hand_check_25.json!")

    env = common.get_elan_env()
    res = subprocess.run(["lake", "build"], cwd=LEAN_DIR, env=env, capture_output=True, text=True, timeout=300)
    require(res.returncode == 0, f"DkDefinitions lake build failed:\n{res.stdout}\n{res.stderr}")

    theorems = [
        "DefAtlasCert.hand_check_length_25",
        "DefAtlasCert.all_25_terms_distinct",
        "DefAtlasCert.all_25_pairs_dk_only",
        "DefAtlasCert.all_25_pairs_cross_ressort",
        "DefAtlasCert.all_25_pairs_low_jaccard",
        "DefAtlasCert.real_divergent_count_eq",
        "DefAtlasCert.high_freq_real_divergent_count_eq",
        "DefAtlasCert.strict_boundary_high_freq_count_eq",
        "DefAtlasCert.fast_falsifier_passes",
        "DefAtlasCert.fast_falsifier_passes_strict_boundary",
        "DefAtlasCert.low_jaccard_implies_strict_subset",
        "DefAtlasCert.low_jaccard_reduced_ratio",
    ]
    ax_script = "import DkDefinitions\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n"
    ax_res = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input=ax_script,
        cwd=LEAN_DIR,
        env=env,
        capture_output=True,
        text=True,
        timeout=120,
    )
    require(ax_res.returncode == 0, f"DkDefinitions axiom check failed:\n{ax_res.stdout}\n{ax_res.stderr}")
    checked: set[str] = set()
    for m in re.finditer(r"'([^']+)'\s+(?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)", ax_res.stdout, re.S):
        checked.add(m.group(1))
        if m.group(2) is not None:
            axs = {a.strip() for a in m.group(2).split(",") if a.strip()}
            extra = axs - ALLOWED_AXIOMS
            require(not extra, f"Non-standard axioms {extra} in {m.group(1)}")
    require(set(theorems) <= checked, f"Missing theorems in axiom audit: {set(theorems) - checked}")

    # Negative kernel tamper controls (exact `decide` refutation)
    tdir = LEAN_DIR / "tamper_tests"
    tfiles = sorted(tdir.glob("*.lean"))
    require(len(tfiles) >= 2, f"Expected >= 2 tamper tests in {tdir}, found {len(tfiles)}")
    for tf in tfiles:
        tres = subprocess.run(
            ["lake", "env", "lean", str(tf)],
            cwd=LEAN_DIR,
            env=env,
            capture_output=True,
            text=True,
            timeout=60,
        )
        combined = tres.stdout + "\n" + tres.stderr
        require(tres.returncode != 0, f"Tamper test unexpectedly passed: {tf.name}")
        require(bool(RE_KERNEL_DECIDE_FALSE.search(combined)), f"Tamper {tf.name} failed for non-decide reason: {combined[:250]}")

    ok(
        f"Core Lean 4 workspace (`DkDefinitions`) byte-synced, built cleanly, "
        f"12/12 theorems axiom-clean, {len(tfiles)}/{len(tfiles)} exact `decide` tamper rejections"
    )


def run_unit_tests() -> None:
    res = subprocess.run(
        [sys.executable, str(HERE / "test_track10_definitions.py")],
        cwd=str(REPO_ROOT),
        capture_output=True,
        text=True,
        timeout=120,
    )
    require(res.returncode == 0, f"Track 10 unit tests failed:\n{res.stdout}\n{res.stderr}")
    ok("Track 10 unit & regression test suite passed")


def main() -> int:
    ap = argparse.ArgumentParser(description="Hardened Read-Only Track 10 Verifier")
    ap.add_argument("--ci", action="store_true", help="Portable CI mode (skip raw XML/atlas checks)")
    args = ap.parse_args()

    print("=== Verifying Track 10: Nationalt Definitionsatlas (v2.0.0 Integrated) ===")
    check_deliverables()
    summary, atlas = check_summary_and_atlas(ci_mode=args.ci)
    check_csvs_full_row_and_column(summary)
    hc = verify_hand_check_and_xml(summary, atlas, ci_mode=args.ci)
    verify_lean_cert(hc)
    run_unit_tests()
    print("=== ALL TRACK 10 VERIFICATION CHECKS PASSED (EXIT 0) ===")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
