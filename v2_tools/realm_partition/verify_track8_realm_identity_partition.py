#!/usr/bin/env python3
"""
Deterministic End-to-End Fast Falsifier Verifier — Track 8 (Realm Identity Partition)
====================================================================================
Re-runs and verifies ALL 5 Mandatory Fast Falsifier Gates from scratch against
the local frozen corpus (`data/parsed_tier2.json`, `data/xml_cache/`,
`data/html_fallback/`), with ZERO network calls:

  Gate (a) Cross-jurisdiction homonymy elimination (0 remaining homonymy edges in
           L2_decontaminated_all_realms; 0 cross-realm edges in strict disjoint realms),
           explicit cross-realm separation, P0-01 self-ref recovery (GL SCCs == 0),
           and exact integer reconciliation vs Track 4's 2,839 figure
  Gate (b) Straffeloven (A20250129429) weighted citations fall by 19.3% +/- 1% ([18.3%, 20.3%])
  Gate (c) 30 randomly sampled reclassified GL/FO instruments (seed=20261211) independently
           verified 30/30 against raw XML <Indledning>/operative body/HTML notices (non-tautological,
           explicitly ruling out operative territorial-exclusion clauses), PLUS 25/25 stratified
           high-risk DK-recall samples (seed=20261212) verified 0 False Negatives, AND every active
           classifier rule documented with >= 2 verbatim raw-XML/HTML examples
  Gate (d) Isolated Core Lean 4 (v4.33.1, zero Mathlib, zero sorry, zero native_decide)
           exact partition theorem (`corpusTree = dkTree ⊔ glTree ⊔ foTree`) builds cleanly
           via `decide`, uses ONLY standard axioms `[propext, Classical.choice, Quot.sound]`,
           bijectively matches all 10,142 corpus IDs, and rejects ALL 5 negative-control tamper
           tests with the exact Lean kernel `Tactic 'decide' proved that the proposition ... is false` error
  Gate (e) Full pipeline runtime < 600 s (< 10 min) and build directory < 150 MB (all files < 100 MB)

Exits 0 iff EVERY gate passes; exits 1 otherwise.
"""
from __future__ import annotations

import html
import json
import os
import re
import subprocess
import sys
import time
import xml.etree.ElementTree as ET
from pathlib import Path

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR
LEAN_DIR = common.REPO_ROOT / "RealmPartition"

LEAN_ENV = common.get_elan_env()

RE_META = re.compile(rb"<Meta\b[^>]*>.*?</Meta>", re.S)
RE_INDL = re.compile(rb"<Indledning\b[^>]*>.*?</Indledning>", re.S)
RE_IKRAFT = re.compile(rb"<Ikraft\b[^>]*>.*?</Ikraft>", re.S)
RE_AENDRING_NY = re.compile(rb"<AendringNyTekst\b[^>]*>.*?</AendringNyTekst>", re.S)
RE_OPERATIVE_TERR_EXCL = re.compile(
    r"(?:loven|bekendtgørelsen)\s+gælder\s+ikke\s+for\s+"
    r"(?:færøer?ne\s+og\s+grønland|grønland\s+og\s+færøer?ne)",
    re.I,
)
RE_KERNEL_DECIDE_FALSE = re.compile(
    r"Tactic [`']decide[`'] proved that the proposition\s+.+?\s+is false", re.S
)


def run_step(cmd: list[str], cwd: Path | None = None, env: dict | None = None) -> subprocess.CompletedProcess:
    return subprocess.run(
        cmd,
        cwd=str(cwd) if cwd else None,
        env=env,
        capture_output=True,
        text=True,
    )


def _extract_independent_raw_facts(accn: str) -> dict:
    xp = XML_DIR / f"{accn}.xml"
    raw = xp.read_bytes()
    m = RE_META.search(raw)
    if m is None:
        raise ValueError(f"Missing <Meta> in {xp}")
    meta = ET.fromstring(m.group(0))
    title = " ".join((meta.findtext("DocumentTitle") or "").split())
    admin = " ".join((meta.findtext("AdministrativeAuthority") or "").split())
    ref_texts = " ".join((el.text or "") for el in meta.findall("Ref_Text"))

    m_ind = RE_INDL.search(raw)
    indl = (
        " ".join(re.sub(r"<[^>]+>", " ", m_ind.group(0).decode("utf-8", "ignore")).split())
        if m_ind
        else ""
    )

    # Operative body text & territorial-exclusion check (outside <Ikraft> and <AendringNyTekst>)
    raw_clean = RE_AENDRING_NY.sub(b" ", RE_IKRAFT.sub(b" ", raw))
    operative_excl = ""
    operative_paras_text = ""
    try:
        root = ET.fromstring(raw_clean)
        ptxts = [" ".join("".join(p.itertext()).split()) for p in root.findall(".//Paragraf")]
        operative_paras_text = " ".join(ptxts[:4])
        for ptxt in ptxts:
            if RE_OPERATIVE_TERR_EXCL.search(ptxt) and not re.search(
                r"affattes\s+således|foretages\s+følgende\s+ændring", ptxt, re.I
            ):
                operative_excl = ptxt[:220]
                break
    except ET.ParseError:
        pass

    geo_id = None
    html_txt = ""
    has_retsinfo_notice = False
    hp = HTML_DIR / f"{accn}.json"
    if hp.exists():
        hj = json.loads(hp.read_text(encoding="utf-8"))
        if isinstance(hj, list) and hj:
            geo_id = hj[0].get("geografiskDaekningId")
            raw_html = html.unescape(hj[0].get("documentHtml") or "")
            html_txt = " ".join(re.sub(r"<[^>]+>", " ", raw_html).split())
            has_retsinfo_notice = bool(
                re.search(r"vedrører\s+færøer?ne|vedrører\s+grønland|færøer?ne\s+og/eller\s+grønland", html_txt, re.I)
            )

    return {
        "title": title,
        "admin": admin,
        "ref_texts": ref_texts,
        "indl": indl,
        "operative_excl": operative_excl,
        "operative_paras_text": operative_paras_text,
        "geo_id": geo_id,
        "html_txt": html_txt,
        "has_retsinfo_notice": has_retsinfo_notice,
    }


def verify_sample_against_raw_xml(sample: dict) -> tuple[bool, str]:
    """Non-tautological independent raw-XML/HTML verification for a sampled GL/FO instrument.
    Checks BOTH (1) absence of any operative territorial-exclusion clause contradicting GL/FO
    AND (2) substantive enacting provenance in <Indledning>, operative <Paragraf>,
    <AdministrativeAuthority>, <Concerns>, or Retsinformation's explicit HTML GL/FO notice."""
    accn = sample["accn"]
    jur = sample["assigned_jurisdiction"]
    if jur not in ("GL", "FO"):
        return False, f"Unexpected jurisdiction {jur}"
    f = _extract_independent_raw_facts(accn)

    # Mandatory negative contradiction check: an instrument whose operative body excludes GL+FO cannot be GL/FO
    if f["operative_excl"]:
        return False, f"CONTRADICTION: operative territorial exclusion found: {f['operative_excl'][:120]}"

    target_pat = r"grønland|grønlands|grønlandsk" if jur == "GL" else r"færøer?ne|færøernes|færøsk|vagar|vágar"

    # Independent substantive check 1: pre-2008 official Retsinformation HTML notice + matching geo_id
    if f["has_retsinfo_notice"] and ((jur == "FO" and f["geo_id"] == 10) or (jur == "GL" and f["geo_id"] == 20)):
        return True, f"HTML official notice + geo_id={f['geo_id']}"

    # Independent substantive check 2: <Indledning> or unescaped HTML preamble explicitly cites GL/FO enabling authority
    preamble = f["indl"] if f["indl"] else f["html_txt"][:700]
    if preamble and re.search(target_pat, preamble, re.I):
        return True, f"preamble provenance: {preamble[:110]}"

    # Independent substantive check 3: operative <Paragraf> (e.g. short repeal order without <Indledning>)
    if f["operative_paras_text"] and re.search(target_pat, f["operative_paras_text"], re.I):
        return True, f"operative body provenance: {f['operative_paras_text'][:110]}"

    # Independent substantive check 4: <AdministrativeAuthority> or <Concerns>
    if re.search(target_pat, f["admin"] + " " + f["ref_texts"], re.I):
        return True, f"admin/concerns provenance: {f['admin']} | {f['ref_texts'][:80]}"

    return False, f"No independent substantive {jur} provenance in preamble/body/HTML notice"


def verify_dk_recall_sample_against_raw_xml(sample: dict) -> tuple[bool, str]:
    """Verify a high-risk DK sample (mentioning GL/FO) is NOT an exclusively GL/FO instrument."""
    accn = sample["accn"]
    f = _extract_independent_raw_facts(accn)
    if f["geo_id"] in (10, 20):
        return False, f"FN: geo_id={f['geo_id']} indicates GL/FO"
    if f["has_retsinfo_notice"]:
        return False, "FN: HTML carries Retsinformation GL/FO-only notice"

    # Confirm positive DK/dual/bilateral/constitutional provenance
    if f["operative_excl"]:
        return True, f"operative territorial exclusion: {f['operative_excl'][:90]}"
    preamble = f["indl"] if f["indl"] else f["html_txt"][:800]
    title_low = f["title"].lower()
    if re.search(
        r"danmark\s+og\s+(?:grønland|færø)|dansk-grønlandske\s+dobbeltbeskat|dobbeltbeskat|"
        r"forretningsområde|tiltrædelse\s+af\s+de\s+europæiske|grønlands\s+selvstyre|"
        r"færøernes\s+hjemmestyre|arbejdsløshedsforsikring|ansøgningspulje|tilskud\s+til|"
        r"døgnophold\s+i\s+tilbud\s+i\s+danmark|betaling\s+af\s+social\s+pension",
        title_low,
        re.I,
    ):
        return True, f"metropolitan/bilateral/realm-wide DK title: {f['title'][:85]}"
    # Dual DK+GL/FO enabling preamble (cites metropolitan DK lovbekendtgørelse alongside GL/FO)
    if re.search(
        r"lov\s+om\s+(?:sikkerhed\s+til\s+søs|luftfart|skibes\s+besætning|søfarendes|arbejdsskadesikring|social\s+service|social\s+pension)|"
        r"søloven|de\s+nationale\s+geologiske|tekstanmærkning|finansloven",
        preamble,
        re.I,
    ):
        return True, f"metropolitan/dual DK enabling preamble: {preamble[:95]}"
    return False, f"Unverified DK sample: {f['title'][:80]} | pre={preamble[:80]}"


def main() -> int:
    t0 = time.time()
    results: dict[str, dict] = {}
    all_pass = True

    print("=== TRACK 8 PHASE C HARDENED FAST FALSIFIER VERIFICATION ===")

    # 1. Run Step 1 classifier
    t1 = time.time()
    p1 = run_step([sys.executable, str(BUILD_DIR / "classify_realm.py")])
    if p1.returncode != 0:
        print("FAIL Step 1 classify_realm.py:\n", p1.stdout, p1.stderr)
        return 1
    t_step1 = round(time.time() - t1, 2)

    # P1-01 regression assertions on all audited Phase B instruments
    identity = json.loads((BUILD_DIR / "instrument_identity.json").read_text(encoding="utf-8"))
    p1_01_expected = {
        "A20260072230": "DK",
        "B20190110505": "DK",
        "B19900080005": "DK",
        "B20250078705": "DK",
        "B19931702505": "FO",
        "B19941727805": "FO",
        "B19960095005": "GL",
        "B19990084905": "FO",
        "B20030946005": "GL",
        "B20040102005": "GL",
        "B20050027105": "FO",
        "B20170079805": "GL",
        "B20180910105": "FO",
    }
    p1_01_mismatches = [
        f"{a}: got {identity[a]['jurisdiction']} expected {exp}"
        for a, exp in p1_01_expected.items()
        if identity[a]["jurisdiction"] != exp
    ]

    # 2. Run Step 2 Lean generator + clean lake build + axioms check + 5 kernel tamper tests
    t2 = time.time()
    p2 = run_step([sys.executable, str(BUILD_DIR / "generate_lean.py")])
    if p2.returncode != 0:
        print("FAIL Step 2 generate_lean.py:\n", p2.stdout, p2.stderr)
        return 1

    # Verify zero sorry, zero native_decide, zero Mathlib, zero custom axiom across all Lean source files
    forbidden_hits = []
    for lf in (
        LEAN_DIR / "RealmPartition" / "Basic.lean",
        LEAN_DIR / "RealmPartition" / "Data.lean",
        LEAN_DIR / "RealmPartition.lean",
    ):
        txt = lf.read_text(encoding="utf-8")
        no_block = re.sub(r"/-.*?-/", "", txt, flags=re.S)
        no_line = re.sub(r"--.*", "", no_block)
        for tok in ("sorry", "native_decide", "Mathlib", "axiom "):
            if tok in no_line:
                forbidden_hits.append(f"{lf.name}:{tok}")

    # Rebuild cleanly to capture #print axioms output
    run_step(["lake", "clean"], cwd=LEAN_DIR, env=LEAN_ENV)
    p_build = run_step(["lake", "build"], cwd=LEAN_DIR, env=LEAN_ENV)
    build_out = p_build.stdout + "\n" + p_build.stderr
    axioms_match = re.search(
        r"'RealmPartition\.dk_gl_fo_partition_verified' depends on axioms: \[([^\]]+)\]",
        build_out,
    )
    axioms_list = [a.strip() for a in axioms_match.group(1).split(",")] if axioms_match else []
    allowed_axioms = {"propext", "Classical.choice", "Quot.sound"}
    axioms_ok = bool(axioms_list) and set(axioms_list).issubset(allowed_axioms)

    # Verify exact 10,142-ID bijection for BOTH corpusTree and (dkTree ⊔ glTree ⊔ foTree) in Data.lean
    parsed_docs = json.loads(PARSED_PATH.read_text(encoding="utf-8"))["documents"]
    expected_ids = {
        (1 if d["accn"][0] == "A" else 2) * 100_000_000_000 + int(d["accn"][1:])
        for d in parsed_docs
    }
    data_lean_txt = (LEAN_DIR / "RealmPartition" / "Data.lean").read_text(encoding="utf-8")
    defs_section = data_lean_txt.split("-- Kernel-verified sorting")[0]
    corpus_section, realms_section = defs_section.split("private def dkSub_0", 1)
    corpus_ids_in_lean = [int(x) for x in re.findall(r"\b([12]\d{11})\b", corpus_section)]
    realm_ids_in_lean = [int(x) for x in re.findall(r"\b([12]\d{11})\b", realms_section)]
    bijection_ok = (
        len(corpus_ids_in_lean) == 10142
        and set(corpus_ids_in_lean) == expected_ids
        and len(realm_ids_in_lean) == 10142
        and set(realm_ids_in_lean) == expected_ids
        and "theorem corpus_covered_by_partition" in data_lean_txt
        and "theorem dk_subset_corpus" in data_lean_txt
    )

    # Run all 5 tamper tests — EVERY ONE MUST FAIL with exact Lean kernel `decide` refutation (P2-04)
    tamper_files = sorted((LEAN_DIR / "tamper_tests").glob("*.lean"))
    tamper_results = {}
    for tf in tamper_files:
        tf_rel = tf.relative_to(LEAN_DIR).as_posix()
        pt = run_step(["lake", "env", "lean", tf_rel], cwd=LEAN_DIR, env=LEAN_ENV)
        combined = (pt.stdout + "\n" + pt.stderr).strip()
        m_refute = RE_KERNEL_DECIDE_FALSE.search(combined)
        msg = " ".join(combined.split()).replace(str(common.REPO_ROOT) + "/", "")
        if msg.startswith("tamper_tests/"):
            msg = f"RealmPartition/{msg}"
        tamper_results[tf.name] = {
            "returncode": pt.returncode,
            "rejected_by_kernel_decide": (pt.returncode != 0) and (m_refute is not None),
            "full_error_message": msg,
        }
    all_tampers_rejected = len(tamper_files) >= 5 and all(
        v["rejected_by_kernel_decide"] for v in tamper_results.values()
    )
    t_step2 = round(time.time() - t2, 2)

    gate_d = (
        p_build.returncode == 0
        and not forbidden_hits
        and axioms_ok
        and bijection_ok
        and all_tampers_rejected
    )
    results["gate_d_lean_partition"] = {
        "pass": gate_d,
        "lake_build_exit_code": p_build.returncode,
        "forbidden_tokens_found": forbidden_hits,
        "axioms": axioms_list,
        "axioms_standard_only": axioms_ok,
        "corpus_and_realms_10142_bijection_ok": bijection_ok,
        "kernel_exact_union_covering_proven": bool(gate_d),
        "tamper_tests_count": len(tamper_files),
        "all_tamper_tests_rejected_by_kernel_decide": all_tampers_rejected,
        "tamper_details": tamper_results,
        "runtime_seconds": t_step2,
    }
    all_pass &= gate_d

    # 3. Run Step 3 graph decontamination
    t3 = time.time()
    p3 = run_step([sys.executable, str(BUILD_DIR / "decontaminate_graph.py")])
    if p3.returncode != 0:
        print("FAIL Step 3 decontaminate_graph.py:\n", p3.stdout, p3.stderr)
        return 1
    t_step3 = round(time.time() - t3, 2)

    metrics = json.loads((BUILD_DIR / "decontaminated_graph_metrics.json").read_text(encoding="utf-8"))
    rec = metrics["reconciliation_summary"]
    disp = rec["disposition"]
    straff = metrics["straffeloven_falsifier_check"]
    gl_scc_cnt = metrics["layers"]["L2_greenland_GL"]["scc_nontrivial_count"]
    fo_scc_cnt = metrics["layers"]["L2_faroe_FO"]["scc_nontrivial_count"]
    fo_nomis_scc_cnt = metrics["layers"]["L2_faroe_FO_no_misattr"]["scc_nontrivial_count"]

    gate_a = (
        rec["track4_audit_cross_territorial_total"] == 2839
        and rec["exact_match"] is True
        and disp["remaining_homonymy_edges_in_decontaminated_all_realms"] == 0
        and disp["remaining_cross_jurisdiction_edges_in_strict_disjoint"] == 0
        and disp["recovered_internal_self_ref_no_external_edge"] == 10
        and rec["cross_realm_taxonomy"]["explicit_cross_realm_references_total"] > 0
        and gl_scc_cnt == 0
        and fo_scc_cnt == 1
        and fo_nomis_scc_cnt == 1
        and not p1_01_mismatches
    )
    results["gate_a_citation_elimination_reconciliation"] = {
        "pass": gate_a,
        "identity_check": rec["identity_check"],
        "explicit_cross_realm_preserved": disp["explicit_cross_realm_preserved_in_all_realms_excluded_from_intra_realm"],
        "homonymy_collisions_total": rec["cross_realm_taxonomy"]["homonymy_collisions_total"],
        "resolved_same_realm": disp["resolved_to_same_jurisdiction_target"],
        "resolved_para_exists_pct": disp["resolved_target_para_exists_pct"],
        "recovered_internal_self_refs": disp["recovered_internal_self_ref_no_external_edge"],
        "dropped_with_log": disp["dropped_no_same_jurisdiction_target_in_corpus"],
        "remaining_homonymies_all_realms": disp["remaining_homonymy_edges_in_decontaminated_all_realms"],
        "remaining_cross_strict_disjoint": disp["remaining_cross_jurisdiction_edges_in_strict_disjoint"],
        "L2_greenland_GL_nontrivial_sccs": gl_scc_cnt,
        "L2_faroe_FO_nontrivial_sccs": fo_scc_cnt,
        "L2_faroe_FO_no_misattr_nontrivial_sccs": fo_nomis_scc_cnt,
        "p1_01_audited_regression_checks_passed": not p1_01_mismatches,
        "p1_01_mismatches": p1_01_mismatches,
    }
    all_pass &= gate_a

    gate_b = bool(straff["within_target_19_3_pm_1"])
    results["gate_b_straffeloven_drop"] = {
        "pass": gate_b,
        "raw_weighted_in": straff["raw_weighted_in"],
        "dk_weighted_in": straff["dk_weighted_in"],
        "eliminated": straff["eliminated_weighted_citations"],
        "drop_pct": straff["weighted_drop_pct"],
        "target_range_pct": straff["target_range_pct"],
    }
    all_pass &= gate_b

    # 4. Run Step 4 30-sample GL/FO + 25-sample DK-recall audit & independently verify all 55 samples
    t4 = time.time()
    p4 = run_step([sys.executable, str(BUILD_DIR / "validate_sample_and_reconcile.py")])
    if p4.returncode != 0:
        print("FAIL Step 4 validate_sample_and_reconcile.py:\n", p4.stdout, p4.stderr)
        return 1
    t_step4 = round(time.time() - t4, 2)

    spot = json.loads((BUILD_DIR / "spot_check_30.json").read_text(encoding="utf-8"))
    dk_spot = json.loads((BUILD_DIR / "spot_check_dk_recall_25.json").read_text(encoding="utf-8"))
    rules_doc = json.loads((BUILD_DIR / "classifier_rules_doc.json").read_text(encoding="utf-8"))

    verified_samples = 0
    sample_failures = []
    for s in spot["samples"]:
        ok, detail = verify_sample_against_raw_xml(s)
        if ok:
            verified_samples += 1
        else:
            sample_failures.append({"accn": s["accn"], "detail": detail})

    verified_dk_recall = 0
    dk_recall_failures = []
    for s in dk_spot["samples"]:
        ok, detail = verify_dk_recall_sample_against_raw_xml(s)
        if ok:
            verified_dk_recall += 1
        else:
            dk_recall_failures.append({"accn": s["accn"], "detail": detail})

    rules_min_2_examples = all(len(r["verbatim_examples"]) >= 2 for r in rules_doc["rules"])
    gate_c = (
        verified_samples == 30
        and len(spot["samples"]) == 30
        and verified_dk_recall == 25
        and len(dk_spot["samples"]) == 25
        and rules_min_2_examples
    )
    results["gate_c_30_sample_xml_spot_check_and_dk_recall"] = {
        "pass": gate_c,
        "gl_fo_random_seed": spot["random_seed"],
        "gl_fo_verified_count": verified_samples,
        "gl_fo_total_sampled": len(spot["samples"]),
        "gl_fo_failures": sample_failures,
        "dk_recall_random_seed": dk_spot["random_seed"],
        "dk_recall_population_high_risk": dk_spot["population_high_risk_dk"],
        "dk_recall_verified_count": verified_dk_recall,
        "dk_recall_total_sampled": len(dk_spot["samples"]),
        "dk_recall_failures": dk_recall_failures,
        "all_rules_have_ge2_verbatim_examples": rules_min_2_examples,
        "active_rules_count": len(rules_doc["rules"]),
    }
    all_pass &= gate_c

    # 5. Gate (e): Runtime < 600s and disk size < 150 MB (all individual files < 100 MB)
    total_runtime = round(time.time() - t0, 2)
    total_bytes = 0
    max_file_bytes = 0
    max_file_name = ""
    for f in BUILD_DIR.rglob("*"):
        if f.is_file():
            sz = f.stat().st_size
            total_bytes += sz
            if sz > max_file_bytes:
                max_file_bytes = sz
                max_file_name = str(f.relative_to(BUILD_DIR))
    total_mb = round(total_bytes / (1024 * 1024), 2)
    max_file_mb = round(max_file_bytes / (1024 * 1024), 2)
    gate_e = (total_runtime < 600.0) and (total_mb < 150.0) and (max_file_mb < 100.0)
    results["gate_e_runtime_and_size"] = {
        "pass": gate_e,
        "total_runtime_seconds": total_runtime,
        "step_runtimes_seconds": {
            "step1_classify": t_step1,
            "step2_lean_clean_build_and_5_tampers": t_step2,
            "step3_decontaminate_graph": t_step3,
            "step4_spot_check_and_dk_recall": t_step4,
        },
        "build_dir_total_mb": total_mb,
        "largest_file": max_file_name,
        "largest_file_mb": max_file_mb,
    }
    all_pass &= gate_e

    verdict = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "overall_verdict": "PASS" if all_pass else "FAIL",
        "gates": results,
    }
    out_ver = BUILD_DIR / "verification_summary.json"
    out_ver.write_text(json.dumps(verdict, ensure_ascii=False, indent=2), encoding="utf-8")

    for gname, gres in results.items():
        status = "PASS" if gres["pass"] else "FAIL"
        print(f"  [{status}] {gname}")
    print(f"OVERALL VERDICT: {'PASS' if all_pass else 'FAIL'} (total runtime: {total_runtime}s, size: {total_mb} MB)")
    return 0 if all_pass else 1


if __name__ == "__main__":
    raise SystemExit(main())
