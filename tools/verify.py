#!/usr/bin/env python3
"""
End-to-end verification & soundness audit for lean-danish-law:
  1. Verifies SHA-256 checksums of all harvested XML and HTML-fallback files against manifest.json.
  2. Audits all .lean source files for forbidden tokens (sorry, admit, native_decide, axiom, unsafe, implemented_by).
  3. Runs #print axioms check on DkLaw.Basic + DkLaw.Index + sampled D/ and C/ theorems.
  4. Runs parser unit tests + 5 Lean 4 kernel negative tamper controls.
  5. Writes results/verification_receipt.json.
"""
from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
XML_DIR = DATA_DIR / "xml_cache"
HTML_DIR = DATA_DIR / "html_fallback"
MANIFEST_PATH = DATA_DIR / "manifest.json"
DKLAW_DIR = ROOT / "DkLaw"
RESULTS_DIR = ROOT / "results"
ELAN_HOME = os.environ.get("ELAN_HOME", os.path.expanduser("~/.elan"))

FORBIDDEN_PATTERNS = [
    ("sorry", re.compile(r"\bsorry\b")),
    ("admit", re.compile(r"\badmit\b")),
    ("native_decide", re.compile(r"\bnative_decide\b")),
    ("axiom", re.compile(r"^\s*axiom\b", re.M)),
    ("unsafe", re.compile(r"^\s*unsafe\b", re.M)),
    ("implemented_by", re.compile(r"\bimplemented_by\b")),
]


def strip_lean_comments(src: str) -> str:
    src = re.sub(r"/-.*?-/", "", src, flags=re.S)
    src = re.sub(r"--[^\n]*", "", src)
    return src


def verify_manifest_hashes() -> dict:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    checked_xml = 0
    checked_fb = 0
    mismatches = []
    for entry in manifest["files"]:
        xp = XML_DIR / entry["filename"]
        if not xp.exists():
            mismatches.append(f"missing_xml:{entry['filename']}")
            continue
        sha = hashlib.sha256(xp.read_bytes()).hexdigest()
        if sha != entry["sha256"]:
            mismatches.append(f"sha_mismatch:{entry['filename']}")
        checked_xml += 1

        fb = entry.get("html_fallback")
        if fb:
            fp = HTML_DIR / fb
            if not fp.exists():
                mismatches.append(f"missing_fb:{fb}")
            else:
                fsha = hashlib.sha256(fp.read_bytes()).hexdigest()
                if fsha != entry.get("html_fallback_sha256"):
                    mismatches.append(f"fb_sha_mismatch:{fb}")
                checked_fb += 1
    assert not mismatches, f"Manifest hash failures: {mismatches[:10]}"
    print(f"[verify] Manifest SHA-256 OK: {checked_xml} XML + {checked_fb} HTML fallbacks verified")
    return {"checked_xml": checked_xml, "checked_html_fallback": checked_fb, "mismatches": 0}


def audit_lean_sources() -> dict:
    lean_files = sorted(DKLAW_DIR.rglob("*.lean")) + ([ROOT / "DkLaw.lean"] if (ROOT / "DkLaw.lean").exists() else [])
    violations = []
    for lf in lean_files:
        src = strip_lean_comments(lf.read_text(encoding="utf-8"))
        # Also mask string literals so Danish words inside law titles don't false-trigger
        src_no_str = re.sub(r'"(?:\\.|[^"\\])*"', '""', src)
        for name, pat in FORBIDDEN_PATTERNS:
            if pat.search(src_no_str):
                violations.append((str(lf.relative_to(ROOT)), name))
    assert not violations, f"Forbidden Lean constructs found: {violations[:10]}"
    print(f"[verify] Source audit OK: {len(lean_files)} .lean files, 0 forbidden tokens")
    return {"lean_files_audited": len(lean_files), "violations": 0}


def audit_axioms() -> dict:
    env = os.environ.copy()
    env["ELAN_HOME"] = ELAN_HOME
    env["PATH"] = f"{ELAN_HOME}/bin:" + env.get("PATH", "")

    d_files = sorted((DKLAW_DIR / "D").glob("*.lean"))
    c_files = sorted((DKLAW_DIR / "C").glob("*.lean"))
    sample_d = d_files[:3]
    sample_c = c_files[:2]

    imports = ["import DkLaw.Basic", "import DkLaw.Index"]
    checks = [
        "#print axioms DkLaw.BST.find_some_mem",
        "#print axioms DkLaw.BST.mem_find_some",
        "#print axioms DkLaw.BST.find_eq_some_iff_mem",
        "#print axioms DkLaw.BST.find_none_not_mem",
        "#print axioms DkLaw.BST.mem_bucket_of_allInBucket",
        "#print axioms DkLaw.BST.bucket_disjoint_not_mem",
        "#print axioms DkLaw.checkOnePara_none_sound",
        "#print axioms DkLaw.checkOnePara_missing_complete",
        "#print axioms DkLaw.checkOnePara_repealed_sound",
        "#print axioms DkLaw.checkOnePara_repealed_stk_sound",
        "#print axioms DkLaw.checkOnePara_stk_oob_sound",
        "#print axioms DkLaw.checkIntParaRefs_nil_sound",
        "#print axioms DkLaw.checkExtParaRefsTo_nil_sound",
        "#print axioms DkLaw.checkMetaRefs_nil_sound",
        "#print axioms DkLaw.checkMetaRefs_missing_complete",
        "#print axioms DkLaw.Index.B_0.bucket_sorted",
        "#print axioms DkLaw.Index.B_0.bucket_partition",
    ]
    for df in sample_d:
        mod = df.stem
        imports.append(f"import DkLaw.D.{mod}")
        checks.append(f"#print axioms DkLaw.D.{mod}.paras_sorted")
    for cf in sample_c:
        mod = cf.stem
        txt = cf.read_text(encoding="utf-8")
        m_thm = re.search(r"^\s*theorem\s+(ext_verified_\w+)\b", txt, re.M)
        if m_thm:
            imports.append(f"import DkLaw.C.{mod}")
            checks.append(f"#print axioms DkLaw.C.{mod}.{m_thm.group(1)}")

    code = "\n".join(imports + [""] + checks) + "\n"
    res = subprocess.run(
        ["nice", "-n", "19", "lake", "env", "lean", "--stdin"],
        input=code,
        text=True,
        capture_output=True,
        cwd=str(ROOT),
        env=env,
        timeout=120,
    )
    assert res.returncode == 0, f"Axiom check failed:\n{res.stdout}\n{res.stderr}"
    banned_axioms = ["sorryAx", "Lean.ofReduceBool", "Lean.trustCompiler"]
    for b in banned_axioms:
        assert b not in res.stdout, f"BANNED AXIOM {b} detected!\n{res.stdout}"
    print(f"[verify] Axiom check OK (0 banned axioms):\n{res.stdout.strip()}")
    return {"checked_theorems": len(checks), "banned_axioms_found": 0, "raw_output": res.stdout.strip()}


def main() -> None:
    h_res = verify_manifest_hashes()
    s_res = audit_lean_sources()
    a_res = audit_axioms()

    # Run unit + tamper tests
    res = subprocess.run([sys.executable, str(ROOT / "tests" / "test_tamper.py")], check=True)
    receipt = {
        "verified_utc": datetime.now(timezone.utc).isoformat(),
        "manifest_integrity": h_res,
        "source_audit": s_res,
        "axiom_audit": a_res,
        "tamper_and_unit_tests": "PASSED" if res.returncode == 0 else "FAILED",
    }
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    out_p = RESULTS_DIR / "verification_receipt.json"
    out_p.write_text(json.dumps(receipt, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[verify] Receipt saved -> {out_p}")


if __name__ == "__main__":
    main()
