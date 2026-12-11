#!/usr/bin/env python3
"""
Deterministic v2.0.0 Verification Runner (Lean 4 + Python Tests + Tamper Controls).

Covers EVERY 3-model-approved v2.0.0 track (Wave 1 Tracks 1, 2, 3, 4, 5, 7, 8 +
Wave 2 Tracks 9 & 10) and explicitly verifies that excluded tracks (Track 6
`DkInterval` and Track 11 `DkDeadlines`/`Track11Deadlines`) are NOT shipped at
repository root.

Usage:
  python3 v2_tools/run_all_v2_tests.py          # Full local verification (incl. live corpus tests if data/ exists)
  python3 v2_tools/run_all_v2_tests.py --ci     # Portable CI mode (works without gitignored data/parsed_tier2.json)
"""
from __future__ import annotations

import argparse
import os
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import common

REPO_ROOT = common.REPO_ROOT
LEAN_WORKSPACES = (
    "DkTimeline",
    "DkRules",
    "StkRewrite",
    "RealmPartition",
    "DkHjemmel",
    "DkDefinitions",
)
EXCLUDED_DIRS = ("DkInterval", "DkDeadlines", "Track11Deadlines")

FORBIDDEN_PATTERNS = [
    ("sorry", re.compile(r"\bsorry\b")),
    ("admit", re.compile(r"\badmit\b")),
    ("native_decide", re.compile(r"\bnative_decide\b")),
    ("axiom", re.compile(r"^\s*axiom\b", re.M)),
    ("unsafe", re.compile(r"^\s*unsafe\b", re.M)),
    ("implemented_by", re.compile(r"\bimplemented_by\b")),
    ("extern", re.compile(r"@\[[^\]]*\bextern\b")),
    ("debug.skipKernelTC", re.compile(r"debug\.skipKernelTC")),
]
BANNED_AXIOMS = ("sorryAx", "Lean.ofReduceBool", "Lean.trustCompiler")
RE_KERNEL_DECIDE_FALSE = re.compile(
    r"Tactic [`']decide[`'] proved that the proposition\s+.+?\s+is false", re.S
)


def strip_lean_comments_and_strings(raw: str) -> str:
    """Comment- and string-aware scrubber for Lean 4 source files (handles nested /- ... -/)."""
    out: list[str] = []
    i = 0
    n = len(raw)
    block_depth = 0
    in_str = False
    while i < n:
        ch = raw[i]
        nxt = raw[i + 1] if i + 1 < n else ""
        if block_depth > 0:
            if ch == "/" and nxt == "-":
                block_depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                block_depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
        elif in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
            elif ch == '"':
                in_str = False
                out.append('"')
                i += 1
            else:
                i += 1
        else:
            if ch == "/" and nxt == "-":
                block_depth = 1
                i += 2
            elif ch == "-" and nxt == "-":
                while i < n and raw[i] != "\n":
                    i += 1
            elif ch == '"':
                in_str = True
                out.append('"')
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise AssertionError(msg)


def check_excluded_tracks() -> None:
    for d in EXCLUDED_DIRS:
        require(not (REPO_ROOT / d).exists(), f"Excluded track directory must not exist at root: {d}")
    print("[PASS] Excluded tracks check (Track 6 DkInterval & Track 11 absent from root)")


def check_lean_sources_and_builds() -> None:
    env = common.get_elan_env()
    total_files = 0
    total_theorems = 0
    for ws in LEAN_WORKSPACES:
        ws_dir = REPO_ROOT / ws
        require(ws_dir.is_dir(), f"Missing Lean workspace: {ws_dir}")
        lean_files = sorted(
            p for p in ws_dir.rglob("*.lean")
            if ".lake" not in p.parts and "tamper_tests" not in p.parts
        )
        require(bool(lean_files), f"No .lean files in {ws_dir}")
        for lf in lean_files:
            cleaned = strip_lean_comments_and_strings(lf.read_text(encoding="utf-8"))
            total_theorems += len(re.findall(r"^\s*(?:private\s+)?theorem\b", cleaned, re.M))
            for name, pat in FORBIDDEN_PATTERNS:
                require(not pat.search(cleaned), f"Forbidden construct {name!r} in {lf}")
        total_files += len(lean_files)

        proc = subprocess.run(
            ["lake", "build"],
            cwd=str(ws_dir),
            env=env,
            capture_output=True,
            text=True,
            timeout=600,
        )
        require(proc.returncode == 0, f"lake build failed in {ws}:\n{proc.stdout}\n{proc.stderr}")
        combined = proc.stdout + "\n" + proc.stderr
        for banned in BANNED_AXIOMS:
            require(banned not in combined, f"Banned axiom {banned} reported in {ws}")
        print(f"[PASS] Lean 4 build + comment-aware scan + axiom check: {ws} ({len(lean_files)} files)")

    # Explicit DkRules/AxiomsCheck.lean run
    proc_ax = subprocess.run(
        ["lake", "env", "lean", "DkRules/AxiomsCheck.lean"],
        cwd=str(REPO_ROOT / "DkRules"),
        env=env,
        capture_output=True,
        text=True,
        timeout=120,
    )
    require(proc_ax.returncode == 0, f"DkRules/AxiomsCheck.lean failed:\n{proc_ax.stdout}\n{proc_ax.stderr}")
    for banned in BANNED_AXIOMS:
        require(banned not in (proc_ax.stdout + proc_ax.stderr), f"Banned axiom in DkRules: {banned}")
    print(f"[PASS] All {len(LEAN_WORKSPACES)} v2 Lean 4 workspaces clean ({total_files} positive files, {total_theorems} theorems, 0 forbidden tokens)")


def check_lean_tamper_controls() -> None:
    env = common.get_elan_env()
    for ws, min_count in (("StkRewrite", 9), ("RealmPartition", 5), ("DkHjemmel", 3), ("DkDefinitions", 2)):
        ws_dir = REPO_ROOT / ws
        tdir = ws_dir / "tamper_tests"
        tfiles = sorted(tdir.glob("*.lean"))
        require(len(tfiles) >= min_count, f"Expected >= {min_count} tamper files in {tdir}, got {len(tfiles)}")
        for tf in tfiles:
            p = subprocess.run(
                ["lake", "env", "lean", str(tf)],
                cwd=str(ws_dir),
                env=env,
                capture_output=True,
                text=True,
                timeout=60,
            )
            combined = p.stdout + "\n" + p.stderr
            require(p.returncode != 0, f"Tamper test unexpectedly passed: {tf}")
            require(
                bool(RE_KERNEL_DECIDE_FALSE.search(combined)),
                f"Tamper test {tf.name} failed for non-decide reason (syntax/import error?): {combined[:300]}",
            )
        print(f"[PASS] {ws} kernel tamper controls: {len(tfiles)}/{len(tfiles)} rejected with exact `decide` refutation")


def check_track1_fixes() -> None:
    import blast_radius as br
    import extract_staged_entries as ese

    # 1. Astra Track 1 defect: transitional hint phrase must NOT suppress an operative dependency
    eng = br.BlastRadiusEngine.__new__(br.BlastRadiusEngine)
    eng.docs_by_accn = {
        "A_TGT": {
            "accn": "A_TGT", "eli": "/eli/lta/2025/1", "docType": "LOVH",
            "shortName": "LOV nr 1 af 01/01/2025", "title": "Testloven", "popularTitle": "Testloven",
            "ressort": "Test", "paras": {"1": {"status": "active", "maxStk": 1, "repealedStks": []}},
        },
        "A_SRC": {
            "accn": "A_SRC", "eli": "/eli/lta/2025/2", "docType": "LOVH",
            "shortName": "LOV nr 2 af 01/01/2025", "title": "Kildeloven", "popularTitle": "Kildeloven",
            "ressort": "Test", "paras": {"1": {"status": "active", "maxStk": 1, "repealedStks": []}},
        },
    }
    eng.ext_by_accn = {
        "A_TGT": [
            ("A_SRC", {"site": "§ 1, stk. 1", "targetPara": "1", "targetStk": 0, "isRange": False,
                       "snippet": "Tidligere gældende regler efter § 1 ophæves."}),
            ("A_SRC", {"site": "§ 2, stk. 1", "targetPara": "1", "targetStk": 0, "isRange": False,
                       "snippet": "Afgørelser træffes efter § 1 i testloven."}),
        ]
    }
    eng.ext_by_para = {("A_TGT", "1"): eng.ext_by_accn["A_TGT"]}
    eng.int_by_para = {}
    eng.meta_by_accn = {}
    eng.title_index = {"testloven": ["A_TGT"]}
    res = eng.query("Testloven § 1", verify_xml=False)
    ebr = res["external_blast_radius"]
    require(ebr["distinct_citing_instruments"] == 1, f"Expected 1 citing instrument: {ebr}")
    require(
        ebr["metropolitan_dk_unshielded_distinct_instruments"] == 1,
        f"Transitional hint erroneously suppressed operative dependency: {ebr}",
    )
    require(
        ebr["transitional_hint_review_flags_accns"] == ["A_SRC"],
        f"Unexpected transitional hint review flags: {ebr}",
    )

    # 2. Fable Audit D2: virkning != ikrafttræden
    all_d, comm_d, eff_d = ese.extract_typed_dates(
        ("har virkning fra og med den 1. januar 2031.",),
        set(),
        "har virkning fra og med den 1. januar 2031.",
    )
    require(
        all_d == ["2031-01-01"] and comm_d == [] and eff_d == ["2031-01-01"],
        f"Unexpected virkning date classification: {(all_d, comm_d, eff_d)}",
    )

    all_d2, comm_d2, eff_d2 = ese.extract_typed_dates(
        ("træder i kraft den 10. januar 2028.",),
        set(),
        "træder i kraft den 10. januar 2028.",
    )
    require(
        all_d2 == ["2028-01-10"] and comm_d2 == ["2028-01-10"] and eff_d2 == [],
        f"Unexpected ikrafttræden date classification: {(all_d2, comm_d2, eff_d2)}",
    )
    print("[PASS] Track 1 unit controls (no hint over-shielding + virkning vs ikrafttræden separation)")


def check_track4_determinism() -> None:
    # Astra Track 4 defect: condensation_longest_path must be identical under PYTHONHASHSEED=1 and 2
    probe = (
        "import sys; sys.path.insert(0, 'v2_tools'); "
        "import build_graph as bg; "
        "nodes = ['a', 'b', 'c', 'd', 'e']; "
        "adj = {'a': {'b', 'c'}, 'b': {'d'}, 'c': {'e'}, 'd': set(), 'e': set()}; "
        "sccs = bg.tarjan_scc(nodes, adj); "
        "res = bg.condensation_longest_path(sccs, adj); "
        "print(res)"
    )
    outs = []
    for seed in ("1", "2", "42", "999"):
        env = os.environ.copy()
        env["PYTHONHASHSEED"] = seed
        p = subprocess.run([sys.executable, "-c", probe], cwd=str(REPO_ROOT), env=env, capture_output=True, text=True)
        require(p.returncode == 0, f"Track 4 probe failed (seed={seed}): {p.stderr}")
        outs.append(p.stdout.strip())
    require(len(set(outs)) == 1, f"Non-deterministic Track 4 path across PYTHONHASHSEED: {outs}")
    print(f"[PASS] Track 4 determinism across PYTHONHASHSEED={{1,2,42,999}}: {outs[0]}")


def check_track7_python_positivity() -> None:
    sys.path.insert(0, str(HERE / "stk_rewrite"))
    import address_map as am

    require(
        am.parse_stk_shift_clause("Stk. 1-2 bliver herefter stk. 0-1.") is None,
        "Zero-target range shift should be rejected",
    )
    require(
        am.parse_stk_shift_clause("Stk. 0 bliver herefter stk. 1.") is None,
        "Zero-source single shift should be rejected",
    )
    require(
        am.parse_stk_shift_clause("Stk. 1 bliver herefter stk. 0.") is None,
        "Zero-target single shift should be rejected",
    )
    require(
        am.parse_stk_shift_clause("Stk. 1 og 2 bliver herefter stk. 0 og 1.") is None,
        "Zero-target pair shift should be rejected",
    )
    require(
        am.parse_stk_shift_clause("Stk. 2-4 bliver herefter stk. 3-5.") is not None,
        "Valid positive range shift should be accepted",
    )
    print("[PASS] Track 7 Python positivity guards (stk >= 1 enforced)")


def run_sub_suite(cmd: list[str], label: str) -> None:
    p = subprocess.run(cmd, cwd=str(REPO_ROOT), env=common.get_elan_env(), capture_output=True, text=True, timeout=600)
    require(p.returncode == 0, f"{label} failed (rc={p.returncode}):\n{p.stdout}\n{p.stderr}")
    print(f"[PASS] {label}")


def main() -> None:
    ap = argparse.ArgumentParser(description="Run all v2.0.0 verification checks")
    ap.add_argument("--ci", action="store_true", help="Portable CI mode (skip tests requiring gitignored data/parsed_tier2.json)")
    args = ap.parse_args()

    check_excluded_tracks()
    check_lean_sources_and_builds()
    check_lean_tamper_controls()
    check_track1_fixes()
    check_track4_determinism()
    check_track7_python_positivity()

    # Track 2
    if args.ci or not common.PARSED_TIER2_PATH.exists():
        run_sub_suite([sys.executable, "v2_tools/test_lsf_linter.py", "--offline-only"], "Track 2 lsf_linter offline tests")
    else:
        run_sub_suite([sys.executable, "v2_tools/test_lsf_linter.py"], "Track 2 lsf_linter full tests (grammar + 18 adversarial + 10/10 live bills)")

    # Track 3 (100% offline via results/v2/sources_cache + compiled DkRules/dkrules_eval; -O safe)
    run_sub_suite([sys.executable, "-O", "v2_tools/verify_rules.py"], "Track 3 DkRules exact-integer cross-check (3,457/3,457)")

    # Track 5 (100% offline 11-test suite)
    run_sub_suite([sys.executable, "v2_tools/test_monitor.py"], "Track 5 parser_v8 + weekly_monitor tests (11/11)")

    # Wave 2 Track 9 (Hjemmelskontrol: DkHjemmel sync, 164/164 axiom audit, 3/3 tamper, unit tests, + raw XML spot-check locally)
    t9_cmd = [sys.executable, "-O", "v2_tools/hjemmelskontrol/verify_track9_hjemmelskontrol.py"]
    if args.ci or not common.PARSED_TIER2_PATH.exists():
        t9_cmd.append("--ci")
    run_sub_suite(t9_cmd, "Track 9 DkHjemmel structural hjemmelskontrol verifier")

    # Wave 2 Track 10 (Nationalt Definitionsatlas: DkDefinitions sync, 100/100 CSV cols, 12/12 axiom audit, 2/2 tamper, unit tests)
    t10_cmd = [sys.executable, "-O", "v2_tools/definitionsatlas/verify_track10_definitionsatlas.py"]
    if args.ci or not common.MANIFEST_TIER2_PATH.exists():
        t10_cmd.append("--ci")
    run_sub_suite(t10_cmd, "Track 10 DkDefinitions national definitions atlas verifier")

    print("\n=== ALL v2.0.0 VERIFICATION CHECKS PASSED ===")


if __name__ == "__main__":
    main()
