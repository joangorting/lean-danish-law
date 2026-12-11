#!/usr/bin/env python3
"""
Deterministic Verification & Fast-Falsifier Harness for Track 7 (Phase C Hardened):
  Formal Stk.-Renumbering Rewrite Engine for the LSF Linter

Checks EVERY mandatory fast-falsifier gate & Phase B hardening criterion in < 60 s
with ZERO network calls:
  Gate 1: Grammar catalogue extracts all 39 Rykningsklausul (33 Stk. + 6 Nr., 0 unclassified,
          39/39 well-formed), 9/9 Phase B missed Stk.-shifts, 2/2 repeal-and-insert forms,
          and all 25/25 'der bliver' continuation clauses (26/26 pairs).
  Gate 2: lsf_linter_v2.py (backed by AddressMap) drops INFO_POST_LBK_DRIFT false-positive rate
          from 58.0% (29/50) to 0.0% (0/21) with ITEM-LEVEL identity equality on all 21 genuine
          drift items and both (2/2) non-drift internal defects.
  Gate 3: ITEM-LEVEL identity equality on all 28/28 intra_statute_shift_alerts across 14 sites
          (24/24 Phase B baseline + 3/3 Phase A live defects + 1/1 Phase C silent-noop live defect
          L 106 § 4, nr. 54 on § 13, stk. 9) + 1/1 NOOP_REPLACEMENT_TEXT_NOT_FOUND alert.
  Gate 4: False-positive HIGH_PARA_REPEAL on L 106 § 15 b is completely eliminated.
  Gate 5: All 42/42 resolved amending sections satisfy Python AddressMap bijection invariants
          (surviving_injective, inserted_disjoint, 25/25 der_bliver clauses = 26/26 pairs).
  Gate 6: Clean-slate Core Lean 4 v4.33.1 build (`lake clean && lake build`), zero Mathlib,
          expanded forbidden-token scan (15 tokens, 0 hits), exhaustive `#print axioms` audit
          over 100% of ALL theorems (331/331) verifying standard axioms ONLY.
  Gate 7: All 9/9 Lean 4 negative-control tamper tests fail Lean's kernel (`exit_code != 0`).
  Gate 8: Verbatim raw-XML evidence extracted from local `bills_cache/` & `data/xml_cache/` for
          all 4 newly caught live defects and 5 eliminated FP classes; dynamically computed
          confusion matrix written to `results/v2/stk_rewrite_confusion_matrix.json`.
  Gate 9: Adversarial composition & grammar tests (cancelling shifts, double-chained shifts,
          3+-item og-list shifts, malformed range rejection, 25/25 der_bliver set agreement,
          silent no-op unmasking).
  Gate 10: Total clean-slate runtime < 60 s and build directory size < 100 MB.

Exits 0 iff ALL 10 gates pass; non-zero otherwise.
"""
from __future__ import annotations

import json
import os
import re
import subprocess
import sys
import tempfile
import time
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path
from typing import Any

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

LEAN_DIR = common.REPO_ROOT / "StkRewrite"
BILLS_DIR = common.get_bills_cache_dir()
XML_CACHE = common.XML_CACHE_DIR
RE_KERNEL_DECIDE_FALSE = re.compile(
    r"Tactic [`']decide[`'] proved that the proposition\s+.+?\s+is false", re.S
)

sys.path.insert(0, str(BUILD_DIR))
import address_map
import grammar_catalogue
import lsf_linter_v2

# Frozen item-level ground-truth sets from sprint_v2/track2_lsf_linter/PHASE_B_AUDIT.md
# plus Phase B Track 7 audit discovery (L 106 § 4, nr. 54 on § 13, stk. 9).
EXPECTED_GENUINE_DRIFT_ITEMS: set[tuple[str, str, str]] = {
    ("L 82", "§ 2, nr. 10", "§ 13 a, stk. 1"),
    ("L 82", "§ 2, nr. 10", "§ 13 b, stk. 1"),
    ("L 82", "§ 2, nr. 10", "§ 13 f"),
    ("L 82", "§ 2, nr. 10", "§ 13 c, stk. 1"),
    ("L 82", "§ 2, nr. 10", "§ 13 e, stk. 4"),
    ("L 82", "§ 2, nr. 18", "§ 13 j, stk. 1"),
    ("L 82", "§ 2, nr. 18", "§ 13 j, stk. 2"),
    ("L 82", "§ 2, nr. 19", "§ 13 j, stk. 1"),
    ("L 82", "§ 2, nr. 19", "§ 13 j, stk. 2"),
    ("L 103", "§ 3, nr. 3", "§ 225, stk. 6"),
    ("L 106", "§ 1, nr. 76", "§ 49 a, stk. 1"),
    ("L 106", "§ 1, nr. 76", "§ 49 a, stk. 3"),
    ("L 106", "§ 1, nr. 76", "§ 80, stk. 6"),
    ("L 106", "§ 1, nr. 76", "§ 105 a"),
    ("L 106", "§ 1, nr. 76", "§ 106, stk. 3"),
    ("L 106", "§ 1, nr. 76", "§ 106, stk. 4"),
    ("L 106", "§ 1, nr. 76", "§ 106, stk. 5"),
    ("L 106", "§ 1, nr. 76", "§ 142 a, stk. 1"),
    ("L 106", "§ 1, nr. 76", "§ 142 a, stk. 2"),
    ("L 106", "§ 1, nr. 76", "§ 212 a, stk. 1"),
    ("L 106", "§ 1, nr. 76", "§ 212 a, stk. 2"),
}

EXPECTED_NON_DRIFT_INTERNAL_ITEMS: set[tuple[str, str, str, str]] = {
    ("L 89", "DANGLING_PROPOSED_INTERNAL_STK", "§ 7, nr. 6", "§ 5, stk. 10"),
    ("L 102", "DANGLING_BILL_NR_REF", "§ 7, stk. 3", "§ 1, nr. 42"),
}

EXPECTED_PHASE_B_BASELINE_INTRA_ITEMS: set[tuple[str, str, str, str]] = {
    ("L 83", "§ 267 a, stk. 1", "§ 260, stk. 9", "§ 260, stk. 10"),
    ("L 83", "§ 267 a, stk. 1", "§ 260, stk. 10", "§ 260, stk. 11"),
    ("L 83", "§ 260, stk. 1", "§ 260, stk. 8", "§ 260, stk. 9"),
    ("L 83", "§ 260, stk. 1", "§ 260, stk. 9", "§ 260, stk. 10"),
    ("L 83", "§ 260, stk. 1", "§ 260, stk. 10", "§ 260, stk. 11"),
    ("L 83", "§ 260, stk. 2", "§ 260, stk. 9", "§ 260, stk. 10"),
    ("L 83", "§ 260, stk. 2", "§ 260, stk. 10", "§ 260, stk. 11"),
    ("L 102", "§ 970, stk. 2", "§ 848, stk. 2", "§ 848, stk. 4"),
    ("L 103", "§ 11, stk. 1", "§ 5, stk. 6", "§ 5, stk. 7"),
    ("L 103", "§ 5, stk. 4", "§ 5, stk. 3", "§ 5, stk. 4"),
    ("L 103", "§ 5, stk. 5", "§ 5, stk. 4", "§ 5, stk. 5"),
    ("L 106", "§ 1, stk. 1", "§ 1, stk. 8", "§ 1, stk. 7"),
    ("L 106", "§ 1, stk. 1", "§ 1, stk. 9", "§ 1, stk. 8"),
    ("L 106", "§ 1, stk. 1", "§ 1, stk. 10", "§ 1, stk. 9"),
    ("L 106", "§ 1, stk. 1", "§ 1, stk. 11", "§ 1, stk. 10"),
    ("L 106", "§ 1, stk. 1", "§ 1, stk. 15", "§ 1, stk. 14"),
    ("L 106", "§ 322", "§ 193, stk. 13", "§ 193, stk. 11"),
    ("L 106", "§ 322", "§ 193, stk. 14", "REPEALED"),
    ("L 110", "§ 21, stk. 1", "§ 21, stk. 2", "§ 21, stk. 3"),
    ("L 110", "§ 21, stk. 1", "§ 21, stk. 3", "§ 21, stk. 4"),
    ("L 110", "§ 21, stk. 1", "§ 21, stk. 4", "§ 21, stk. 5"),
    ("L 110", "§ 21, stk. 1", "§ 21, stk. 5", "§ 21, stk. 6"),
    ("L 110", "§ 21, stk. 1", "§ 21, stk. 6", "§ 21, stk. 7"),
    ("L 110", "§ 21, stk. 1", "§ 21, stk. 7", "§ 21, stk. 8"),
}

EXPECTED_NEWLY_CAUGHT_INTRA_ITEMS: set[tuple[str, str, str, str]] = {
    ("L 89", "§ 68, stk. 2", "§ 93, stk. 3", "§ 93, stk. 4"),
    ("L 89", "§ 97", "§ 93, stk. 3", "§ 93, stk. 4"),
    ("L 106", "§ 13, stk. 3", "§ 8 a, stk. 6", "§ 8 a, stk. 5"),
    # Newly unmasked Phase C silent-noop live defect (L 106 § 4, nr. 54):
    ("L 106", "§ 13, stk. 9", "§ 13, stk. 6", "§ 13, stk. 7"),
}

EXPECTED_ALL_INTRA_ITEMS = EXPECTED_PHASE_B_BASELINE_INTRA_ITEMS | EXPECTED_NEWLY_CAUGHT_INTRA_ITEMS

PHASE_B_BASELINE = {
    "drift_internal_tp": 21,
    "drift_internal_fp": 29,
    "drift_internal_fn": 0,
    "intra_statute_tp": 24,
    "intra_statute_fp": 0,
    "intra_statute_fn": 4,  # 3 Phase A missed + 1 Phase C silent-noop missed
    "stk_shifts_tp": 24,
    "stk_shifts_fp": 0,
    "stk_shifts_fn": 9,
    "high_para_repeal_tp": 0,
    "high_para_repeal_fp": 1,
    "high_para_repeal_fn": 0,
}

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}

FORBIDDEN_LEAN_TOKENS = (
    "sorry",
    "admit",
    "native_decide",
    "Mathlib",
    "axiom",
    "unsafe",
    "implemented_by",
    "extern",
    "partial",
    "opaque",
    "sorryAx",
    "ofReduceBool",
    "trustCompiler",
    "lcProof",
    "set_option debug",
)


def _lean_env() -> dict[str, str]:
    return common.get_elan_env()


def _extract_raw_para_snippet(accn: str, para_num_str: str, needle: str = "") -> str:
    """Read verbatim paragraph text directly from read-only data/xml_cache/<accn>.xml."""
    p = XML_CACHE / f"{accn}.xml"
    if not p.exists():
        return f"[MISSING {p}]"
    root = ET.parse(p).getroot()
    target_exp = f"§ {para_num_str}."
    for pel in root.findall(".//Paragraf"):
        ex = pel.find("Explicatus")
        if ex is None:
            continue
        etx = re.sub(r"\s+", " ", "".join(ex.itertext())).strip()
        if etx == target_exp:
            full = re.sub(r"\s+", " ", "".join(pel.itertext())).strip()
            if needle:
                idx = full.find(needle)
                if idx >= 0:
                    lo = max(0, idx - 110)
                    hi = min(len(full), idx + len(needle) + 120)
                    return ("..." if lo > 0 else "") + full[lo:hi] + ("..." if hi < len(full) else "")
            return full[:260] + ("..." if len(full) > 260 else "")
    return f"[NOT FOUND {target_exp} in {accn}.xml]"


def _extract_raw_bill_nr_snippet(bill_accn: str, sec_label: str, nr_label: str) -> str:
    """Read verbatim <AendringsNummer> text directly from read-only bills_cache/<bill>.xml."""
    p = BILLS_DIR / f"{bill_accn}.xml"
    root = ET.parse(p).getroot()
    for sec in root.findall(".//AendringCentreretParagraf"):
        sex = sec.find("Explicatus")
        if sex is None:
            continue
        if re.sub(r"\s+", " ", "".join(sex.itertext())).strip() != sec_label:
            continue
        for nr in sec.findall(".//AendringsNummer"):
            nex = nr.find("Explicatus")
            if nex is None:
                continue
            if re.sub(r"\s+", " ", "".join(nex.itertext())).strip() == nr_label:
                txt = re.sub(r"\s+", " ", "".join(nr.itertext())).strip()
                return txt[:280] + ("..." if len(txt) > 280 else "")
    return f"[NOT FOUND {bill_accn} {sec_label} {nr_label}]"


def _dir_size_bytes(root: Path) -> int:
    total = 0
    for p in root.rglob("*"):
        if p.is_file():
            total += p.stat().st_size
    return total


def _collect_all_lean_theorems(lean_files: list[Path]) -> list[str]:
    """Extract fully-qualified theorem names from all Lean 4 source files."""
    theorems: list[str] = []
    for lf in sorted(lean_files):
        txt = lf.read_text(encoding="utf-8")
        no_comments = re.sub(r"/-.*?-/", "", txt, flags=re.S)
        no_comments = re.sub(r"--[^\n]*", "", no_comments)
        ns_match = re.search(r"^\s*namespace\s+([A-Za-z0-9_.]+)", no_comments, re.M)
        ns = ns_match.group(1) if ns_match else ""
        for m in re.finditer(r"^\s*theorem\s+([A-Za-z0-9_']+)", no_comments, re.M):
            name = m.group(1)
            theorems.append(f"{ns}.{name}" if ns else name)
    return theorems


def _run_adversarial_tests(corpus: lsf_linter_v2.CorpusIndex, bill_results: list[dict[str, Any]], cat: dict[str, Any]) -> dict[str, Any]:
    """Gate 9: Deterministic adversarial composition, grammar & no-op tests."""
    checks: dict[str, bool] = {}

    # Adv1: Cancelling shifts on A20250153929 § 8 a -> 0 false-positive shift alerts & 0 HIGH_STK_SHIFT
    cancel_xml = """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta><AccessionNumber>SYNTH2026CANCEL</AccessionNumber><Number>991</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession><DocumentTitle>Cancelling Shift PoC</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction></Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I lov om ejendomskreditselskaber, jf. lovbekendtgørelse nr. 1539 af 18. november 2025, foretages følgende ændringer:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>§ 8 a, stk. 4, ophæves.</AendringDefinition>
        <AendringAktion><AendringNyTekst /></AendringAktion>
        <Rykningsklausul>Stk. 5-7 bliver herefter stk. 4-6.</Rykningsklausul>
      </Aendring></AendringsNummer>
      <AendringsNummer><Explicatus>2.</Explicatus><Aendring>
        <AendringDefinition>I § 8 a indsættes efter stk. 3 som nyt stykke:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Stk><Explicatus>Stk. 4.</Explicatus> Nyt stk. 4.</Stk></AendringNyTekst></AendringAktion>
        <Rykningsklausul>Stk. 4-6 bliver herefter stk. 5-7.</Rykningsklausul>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf><Explicatus>§ 2</Explicatus><Stk>Loven træder i kraft den 1. januar 2027.</Stk></IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>"""
    with tempfile.TemporaryDirectory() as td:
        p = Path(td) / "SYNTH2026CANCEL.xml"
        p.write_text(cancel_xml, encoding="utf-8")
        rc = lsf_linter_v2.lint_bill(p, corpus)
    checks["adv1_cancelling_shifts_zero_fp"] = (
        len(rc["intra_statute_shift_alerts"]) == 0
        and sum(1 for x in rc["blast_radius"] if x["severity"] == "HIGH_STK_SHIFT") == 0
    )

    # Adv2: Double-chained shifts on A20250153929 § 8 a (Stk. 2-5 -> 3-6, then Stk. 5 og 6 -> 6 og 7)
    # Pre-bill coordinates: stk. 4 -> 6 (+2), stk. 5 -> 7 (+2), stk. 6 -> UNCHANGED!
    chain_xml = """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta><AccessionNumber>SYNTH2026CHAIN</AccessionNumber><Number>992</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession><DocumentTitle>Chained Shift PoC</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction></Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I lov om ejendomskreditselskaber, jf. lovbekendtgørelse nr. 1539 af 18. november 2025, foretages følgende ændringer:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>I § 8 a indsættes efter stk. 1 som nyt stykke:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Stk><Explicatus>Stk. 2.</Explicatus> Nyt stk. 2.</Stk></AendringNyTekst></AendringAktion>
        <Rykningsklausul>Stk. 2-5 bliver herefter stk. 3-6.</Rykningsklausul>
      </Aendring></AendringsNummer>
      <AendringsNummer><Explicatus>2.</Explicatus><Aendring>
        <AendringDefinition>I § 8 a indsættes efter stk. 4 som nyt stykke:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Stk><Explicatus>Stk. 5.</Explicatus> Nyt stk. 5.</Stk></AendringNyTekst></AendringAktion>
        <Rykningsklausul>Stk. 5 og 6 bliver herefter stk. 6 og 7.</Rykningsklausul>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf><Explicatus>§ 2</Explicatus><Stk>Loven træder i kraft den 1. januar 2027.</Stk></IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>"""
    # Direct AddressMap verification on 7-stk § 8 a:
    am_chain = address_map.AddressMap({"8 a": {"status": "active", "maxStk": 7, "repealedStks": []}})
    am_chain.apply_amendments([
        {
            "nr": 1,
            "definition": "I § 8 a indsættes efter stk. 1 som nyt stykke:",
            "full_text": "Stk. 2-5 bliver herefter stk. 3-6.",
            "parsed": {"op": "INSERT_STK", "targets": [{"para": "8 a", "stk": 1}], "after_stk": 1, "new_stks": [2]},
        },
        {
            "nr": 2,
            "definition": "I § 8 a indsættes efter stk. 4 som nyt stykke:",
            "full_text": "Stk. 5 og 6 bliver herefter stk. 6 og 7.",
            "parsed": {"op": "INSERT_STK", "targets": [{"para": "8 a", "stk": 4}], "after_stk": 4, "new_stks": [5]},
        },
    ])
    # Notice: after nr. 1, pre stk. 5 -> 6 collides with pre stk. 6 unless stk. 6 also shifts;
    # let's test a valid collision-free double chain (nr. 1: Stk. 2-7 -> 3-8; nr. 2: Stk. 6-8 -> 7-9):
    am_chain2 = address_map.AddressMap({"8 a": {"status": "active", "maxStk": 7, "repealedStks": []}})
    am_chain2.apply_amendments([
        {
            "nr": 1,
            "definition": "I § 8 a indsættes efter stk. 1 som nyt stykke:",
            "full_text": "Stk. 2-7 bliver herefter stk. 3-8.",
            "parsed": {"op": "INSERT_STK", "targets": [{"para": "8 a", "stk": 1}], "after_stk": 1, "new_stks": [2]},
        },
        {
            "nr": 2,
            "definition": "I § 8 a indsættes efter stk. 5 som nyt stykke:",
            "full_text": "Stk. 6-8 bliver herefter stk. 7-9.",
            "parsed": {"op": "INSERT_STK", "targets": [{"para": "8 a", "stk": 5}], "after_stk": 5, "new_stks": [6]},
        },
    ])
    # Pre stk. 4 -> 5 (+1); Pre stk. 5 -> 6 -> 7 (+2); Pre stk. 6 -> 7 -> 8 (+2)!
    chain_valid_xml = chain_xml.replace(
        "Stk. 2-5 bliver herefter stk. 3-6.", "Stk. 2-7 bliver herefter stk. 3-8."
    ).replace(
        "I § 8 a indsættes efter stk. 4 som nyt stykke:", "I § 8 a indsættes efter stk. 5 som nyt stykke:"
    ).replace(
        "<Explicatus>Stk. 5.</Explicatus> Nyt stk. 5.", "<Explicatus>Stk. 6.</Explicatus> Nyt stk. 6."
    ).replace(
        "Stk. 5 og 6 bliver herefter stk. 6 og 7.", "Stk. 6-8 bliver herefter stk. 7-9."
    )
    with tempfile.TemporaryDirectory() as td:
        p2 = Path(td) / "SYNTH2026CHAIN.xml"
        p2.write_text(chain_valid_xml, encoding="utf-8")
        rch = lsf_linter_v2.lint_bill(p2, corpus)
    # Check pre stk. 5 -> stk. 7 and pre stk. 6 -> stk. 8, with NO duplicate citing sites!
    ch_keys = [(a["unamended_citing_site"], a["cited_target"]) for a in rch["intra_statute_shift_alerts"]]
    ch_map = {(a["unamended_citing_site"], a["cited_target"]): a["resolved_post_target"] for a in rch["intra_statute_shift_alerts"]}
    checks["adv2_double_chained_pre_coords_and_dedup"] = (
        am_chain2.verify_invariants()["all_invariants_hold"]
        and am_chain2.resolve_pre("8 a", 5).post == ("8 a", 7)
        and am_chain2.resolve_pre("8 a", 6).post == ("8 a", 8)
        and len(ch_keys) == len(set(ch_keys))
        and ch_map.get(("§ 12, stk. 2", "§ 8 a, stk. 5")) == "§ 8 a, stk. 7"
        and ch_map.get(("§ 13, stk. 3", "§ 8 a, stk. 6")) == "§ 8 a, stk. 8"
    )

    # Adv3: 3+-item og-list shift syntax (D6)
    sh_list = address_map.parse_stk_shift_clause("Stk. 2, 3 og 4 bliver herefter stk. 3, 4 og 5.")
    am_list = address_map.AddressMap({"10": {"status": "active", "maxStk": 4, "repealedStks": []}})
    am_list.apply_amendments([
        {
            "nr": 1,
            "definition": "I § 10 indsættes efter stk. 1 som nyt stykke:",
            "full_text": "Stk. 2, 3 og 4 bliver herefter stk. 3, 4 og 5.",
            "parsed": {"op": "INSERT_STK", "targets": [{"para": "10", "stk": 1}], "after_stk": 1, "new_stks": [2]},
        }
    ])
    checks["adv3_three_item_og_list_shift"] = (
        sh_list is not None
        and sh_list["construct"] == "STK_SHIFT_LIST_OG"
        and sh_list["explicit_map"] == {2: 3, 3: 4, 4: 5}
        and am_list.resolve_pre("10", 4).post == ("10", 5)
        and am_list.verify_invariants()["all_invariants_hold"]
        and any(op.kind == "stkShiftList" for op in am_list.lean_ops)
    )

    # Adv4: Malformed range shift rejection (D3)
    bad1 = address_map.parse_stk_shift_clause("Stk. 3-5 bliver herefter stk. 4-9.")
    bad2 = address_map.parse_stk_shift_clause("Stk. 5-3 bliver herefter stk. 6-4.")
    bad3 = address_map.parse_stk_shift_clause("Stk. 3 og 3 bliver herefter stk. 4 og 5.")
    bad4 = address_map.parse_stk_shift_clause("Stk. 3 og 4 bliver herefter stk. 5 og 5.")
    bad_raised = False
    try:
        address_map.AddressMap({"10": {"status": "active", "maxStk": 5, "repealedStks": []}})._apply_shift_clause(
            1, "10", {
                "construct": "STK_SHIFT_RANGE_DASH",
                "old_start": 3, "old_end": 5, "new_start": 4, "new_end": 9,
                "explicit_map": {3: 4, 4: 5, 5: 6}, "delta": 1, "raw": "bad",
            }
        )
    except ValueError:
        bad_raised = True
    checks["adv4_malformed_range_and_pair_rejected"] = (
        bad1 is None and bad2 is None and bad3 is None and bad4 is None and bad_raised
    )

    # Adv5: Exact 25/25 der_bliver set agreement between grammar_catalogue and AddressMap (D2)
    cat_clauses = {
        (e["bill_accn"], e["bill_section"].lstrip("§ ").rstrip("."), int(e["nr"].rstrip(".")))
        for e in cat["continuation_entries"]
    }
    amap_clauses = set()
    for r in bill_results:
        accn = r["meta"]["accn"]
        for rep in r.get("address_map_reports", []):
            bsec = rep["bill_section"].lstrip("§ ").rstrip(".")
            # Reconstruct checked clauses from der_bliver_details if present
            for chk in rep.get("der_bliver_checks", []):
                amap_clauses.add((accn, bsec, int(chk["nr"])))
    checks["adv5_der_bliver_25_exact_set_agreement"] = (
        len(cat_clauses) == 25
        and len(amap_clauses) == 25
        and ("202612L00106", "4", 52) in cat_clauses
        and ("202612L00106", "4", 54) in cat_clauses
        and cat_clauses == amap_clauses
    )

    # Adv6: Silent no-op replacement unmasked on L 106 § 4, nr. 54 (D7)
    l106 = next(r for r in bill_results if r["meta"]["bill_nr"] == "L 106")
    noop_106 = l106.get("noop_replacement_alerts", [])
    checks["adv6_noop_replacement_L106_nr54_unmasked"] = (
        len(noop_106) == 1
        and noop_106[0]["kind"] == "NOOP_REPLACEMENT_TEXT_NOT_FOUND"
        and noop_106[0]["bill_section"] == "§ 4, nr. 54"
        and noop_106[0]["citing_site"] == "§ 13, stk. 9"
        and "jf. stk. 6" in noop_106[0]["missing_old_texts"]
    )

    return checks


def main() -> int:
    t0 = time.monotonic()
    gates: dict[str, dict[str, Any]] = {}
    all_pass = True

    def record(name: str, passed: bool, detail: Any) -> None:
        nonlocal all_pass
        if not passed:
            all_pass = False
        gates[name] = {"pass": passed, "detail": detail}
        status = "PASS" if passed else "FAIL"
        print(f"[{status}] {name}: {detail}")

    # ------------------------------------------------------------------
    # Gate 1: Grammar Catalogue (all 9 missed Stk.-shifts + 33 Stk. shifts + 25 der_bliver)
    # ------------------------------------------------------------------
    cat = grammar_catalogue.extract_catalogue(BILLS_DIR)
    (common.RESULTS_V2_DIR / "stk_rewrite_grammar_catalogue.json").write_text(
        json.dumps(cat, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    cs = cat["summary"]
    all_wf = all(e.get("well_formed", False) for e in cat["rykningsklausul_entries"])
    g1_ok = (
        cs["total_rykningsklausul"] == 39
        and cs["total_stk_shifts"] == 33
        and cs["unclassified_rykningsklausul"] == 0
        and all_wf
        and cs["phase_b_missed_9_shifts_found"] == 9
        and cs["total_repeal_and_insert"] == 2
        and cs["total_der_bliver_continuations"] == 25
        and cs["total_der_bliver_pairs"] == 26
    )
    record("Gate1_GrammarCatalogue", g1_ok, {**cs, "all_rykningsklausul_well_formed": all_wf})

    # ------------------------------------------------------------------
    # Gate 2, 3, 4, 5: Run lsf_linter_v2.py on all 10 cached bills
    # ------------------------------------------------------------------
    t_lint0 = time.monotonic()
    corpus = lsf_linter_v2.CorpusIndex(lsf_linter_v2.DEFAULT_CORPUS)
    manifest = json.loads((BILLS_DIR / "manifest.json").read_text(encoding="utf-8"))
    bill_results = []
    for b in manifest["bills"]:
        res = lsf_linter_v2.lint_bill(BILLS_DIR / b["filename"], corpus)
        bill_results.append(res)
    lint_secs = round(time.monotonic() - t_lint0, 3)

    by_bill = {r["meta"]["bill_nr"]: r for r in bill_results}

    # Gate 2: Item-level INFO_POST_LBK_DRIFT & non-drift internal issues
    actual_drift_items: set[tuple[str, str, str]] = set()
    actual_non_drift_items: set[tuple[str, str, str, str]] = set()
    for bn, r in by_bill.items():
        for it in r["internal_issues"]:
            tgt = it.get("target") or it.get("ref") or ""
            if it.get("severity") == "INFO_POST_LBK_DRIFT":
                actual_drift_items.add((bn, it["site"], tgt))
            else:
                actual_non_drift_items.add((bn, it["kind"], it["site"], tgt))

    drift_tp = len(actual_drift_items & EXPECTED_GENUINE_DRIFT_ITEMS)
    drift_fp = len(actual_drift_items - EXPECTED_GENUINE_DRIFT_ITEMS)
    drift_fn = len(EXPECTED_GENUINE_DRIFT_ITEMS - actual_drift_items)
    drift_total = len(actual_drift_items)
    drift_fpr = (drift_fp / drift_total) if drift_total > 0 else 0.0
    drift_prec = (drift_tp / drift_total) if drift_total > 0 else 1.0

    g2_ok = (
        actual_drift_items == EXPECTED_GENUINE_DRIFT_ITEMS
        and actual_non_drift_items == EXPECTED_NON_DRIFT_INTERNAL_ITEMS
        and drift_fp == 0
        and drift_fn == 0
        and drift_fpr < 0.05
    )
    record(
        "Gate2_DriftFalsePositiveDropItemLevel",
        g2_ok,
        {
            "baseline_fpr": "58.0% (29/50)",
            "v2_fpr": f"{drift_fpr*100:.1f}% ({drift_fp}/{drift_total})",
            "v2_drift_tp": drift_tp,
            "v2_drift_fp": drift_fp,
            "v2_drift_fn": drift_fn,
            "v2_non_drift_items_exact_match": actual_non_drift_items == EXPECTED_NON_DRIFT_INTERNAL_ITEMS,
        },
    )

    # Gate 3: Item-level intra-statute shift alerts (24 baseline + 3 Phase A + 1 Phase C silent-noop = 28)
    actual_intra_items: set[tuple[str, str, str, str]] = set()
    intra_by_bill: dict[str, int] = {}
    all_noops: list[dict[str, Any]] = []
    for bn, r in by_bill.items():
        alerts = r["intra_statute_shift_alerts"]
        if alerts:
            intra_by_bill[bn] = len(alerts)
        for a in alerts:
            actual_intra_items.add((
                bn,
                a["unamended_citing_site"],
                a["cited_target"],
                a["resolved_post_target"],
            ))
        all_noops.extend(r.get("noop_replacement_alerts", []))

    intra_tp = len(actual_intra_items & EXPECTED_ALL_INTRA_ITEMS)
    intra_fp = len(actual_intra_items - EXPECTED_ALL_INTRA_ITEMS)
    intra_fn = len(EXPECTED_ALL_INTRA_ITEMS - actual_intra_items)
    intra_sites = len({(bn, site) for bn, site, _, _ in actual_intra_items})

    g3_ok = (
        actual_intra_items == EXPECTED_ALL_INTRA_ITEMS
        and intra_tp == 28
        and intra_fp == 0
        and intra_fn == 0
        and intra_sites == 14
        and len(all_noops) == 1
    )
    record(
        "Gate3_IntraStatuteShiftAlertsItemLevel",
        g3_ok,
        {
            "total_alerts": len(actual_intra_items),
            "unique_citing_sites": intra_sites,
            "by_bill": intra_by_bill,
            "phase_b_baseline_preserved": EXPECTED_PHASE_B_BASELINE_INTRA_ITEMS.issubset(actual_intra_items),
            "all_4_newly_caught_live_defects": EXPECTED_NEWLY_CAUGHT_INTRA_ITEMS.issubset(actual_intra_items),
            "noop_replacement_alerts": len(all_noops),
            "missing_items": sorted(EXPECTED_ALL_INTRA_ITEMS - actual_intra_items),
            "extra_items": sorted(actual_intra_items - EXPECTED_ALL_INTRA_ITEMS),
        },
    )

    # Gate 4: False HIGH_PARA_REPEAL on L 106 § 15 b is gone
    l106_para_repeals = [
        br for br in by_bill["L 106"]["blast_radius"]
        if br["severity"] == "HIGH_PARA_REPEAL"
    ]
    all_high_para_repeals = [
        br for r in bill_results for br in r["blast_radius"]
        if br["severity"] == "HIGH_PARA_REPEAL"
    ]
    has_false_15b = any("15 b" in br["affected_para"] for br in l106_para_repeals)
    g4_ok = (not has_false_15b) and len(l106_para_repeals) == 0
    record(
        "Gate4_NoFalseHighParaRepealL106_15b",
        g4_ok,
        {"l106_high_para_repeals": len(l106_para_repeals), "total_high_para_repeals": len(all_high_para_repeals), "has_15b": has_false_15b},
    )

    # Gate 5: Python AddressMap invariants across all 42 resolved amending sections
    all_amap_reports = [rep for r in bill_results for rep in r.get("address_map_reports", [])]
    inv_pass_count = sum(1 for rep in all_amap_reports if rep["invariants"]["all_invariants_hold"])
    total_shifts_in_linter = sum(rep["stk_shifts"] for rep in all_amap_reports)
    total_der_bliver_clauses = sum(rep["invariants"]["der_bliver_clauses_checked"] for rep in all_amap_reports)
    total_der_bliver_pairs = sum(rep["invariants"]["der_bliver_checked"] for rep in all_amap_reports)
    total_der_bliver_mismatches = sum(len(rep["invariants"]["der_bliver_mismatches"]) for rep in all_amap_reports)
    g5_ok = (
        len(all_amap_reports) == 42
        and inv_pass_count == 42
        and total_shifts_in_linter == 33
        and total_der_bliver_clauses == 25
        and total_der_bliver_pairs == 26
        and total_der_bliver_mismatches == 0
    )
    record(
        "Gate5_AddressMapInvariants",
        g5_ok,
        {
            "sections_checked": len(all_amap_reports),
            "sections_passing": inv_pass_count,
            "stk_shifts_modeled": total_shifts_in_linter,
            "der_bliver_clauses_checked": total_der_bliver_clauses,
            "der_bliver_pairs_checked": total_der_bliver_pairs,
            "der_bliver_mismatches": total_der_bliver_mismatches,
        },
    )

    # ------------------------------------------------------------------
    # Gate 6: Clean-Slate Core Lean 4 v4.33.1 Build + 15-Token Scan + 100% Axiom Audit
    # ------------------------------------------------------------------
    lean_files = sorted(list((LEAN_DIR / "StkRewrite").rglob("*.lean")) + [LEAN_DIR / "StkRewrite.lean"])
    forbidden_hits: list[str] = []
    for lf in lean_files:
        txt = lf.read_text(encoding="utf-8")
        no_comments = re.sub(r"/-.*?-/", "", txt, flags=re.S)
        no_comments = re.sub(r"--[^\n]*", "", no_comments)
        for bad in FORBIDDEN_LEAN_TOKENS:
            if " " in bad:
                if bad in no_comments:
                    forbidden_hits.append(f"{lf.name}: {bad}")
            elif re.search(rf"\b{re.escape(bad)}\b", no_comments):
                forbidden_hits.append(f"{lf.name}: {bad}")

    all_theorems = _collect_all_lean_theorems(lean_files)

    t_lean0 = time.monotonic()
    proc_clean = subprocess.run(
        ["lake", "clean"],
        cwd=str(LEAN_DIR),
        env=_lean_env(),
        capture_output=True,
        text=True,
        timeout=60,
    )
    proc_build = subprocess.run(
        ["lake", "build"],
        cwd=str(LEAN_DIR),
        env=_lean_env(),
        capture_output=True,
        text=True,
        timeout=120,
    )
    # Exhaustive `#print axioms` across ALL theorems via `lake env lean --stdin`
    axiom_script = "import StkRewrite\n" + "\n".join(f"#print axioms {thm}" for thm in all_theorems) + "\n"
    proc_axioms = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=str(LEAN_DIR),
        env=_lean_env(),
        input=axiom_script,
        capture_output=True,
        text=True,
        timeout=60,
    )
    lean_secs = round(time.monotonic() - t_lean0, 3)

    axiom_lines: list[str] = []
    bad_axioms: list[str] = []
    axiom_breakdown: Counter[str] = Counter()
    audited_theorems: set[str] = set()
    for line in (proc_axioms.stdout + "\n" + proc_axioms.stderr).splitlines():
        m_none = re.search(r"'([^']+)' does not depend on any axioms", line)
        if m_none:
            audited_theorems.add(m_none.group(1))
            axiom_lines.append(line.strip())
            axiom_breakdown["none (pure kernel decide)"] += 1
            continue
        m_ax = re.search(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", line)
        if m_ax:
            thm_n = m_ax.group(1)
            audited_theorems.add(thm_n)
            axiom_lines.append(line.strip())
            axs = sorted({a.strip() for a in m_ax.group(2).split(",") if a.strip()})
            axiom_breakdown["[" + ", ".join(axs) + "]"] += 1
            extra = set(axs) - ALLOWED_AXIOMS
            if extra:
                bad_axioms.append(f"{line.strip()} (extra={sorted(extra)})")

    g6_ok = (
        proc_clean.returncode == 0
        and proc_build.returncode == 0
        and proc_axioms.returncode == 0
        and len(forbidden_hits) == 0
        and len(all_theorems) >= 330
        and len(audited_theorems) == len(all_theorems)
        and len(bad_axioms) == 0
    )
    record(
        "Gate6_Lean4CleanBuildAnd100PctAxioms",
        g6_ok,
        {
            "lake_clean_rc": proc_clean.returncode,
            "lake_build_rc": proc_build.returncode,
            "axiom_check_rc": proc_axioms.returncode,
            "lean_files_checked": len(lean_files),
            "forbidden_tokens_checked": len(FORBIDDEN_LEAN_TOKENS),
            "forbidden_hits": forbidden_hits,
            "total_theorems": len(all_theorems),
            "theorems_axiom_audited": len(audited_theorems),
            "axiom_breakdown": dict(sorted(axiom_breakdown.items())),
            "bad_axioms": bad_axioms,
            "clean_lean_seconds": lean_secs,
        },
    )

    # ------------------------------------------------------------------
    # Gate 7: Lean 4 Negative-Control Tamper Tests (all 9 MUST fail with exact `decide` refutation)
    # ------------------------------------------------------------------
    tamper_dir = LEAN_DIR / "tamper_tests"
    tamper_files = sorted(tamper_dir.glob("*.lean"))
    tamper_results: list[dict[str, Any]] = []
    for tf in tamper_files:
        tf_rel = tf.relative_to(LEAN_DIR).as_posix()
        p_t = subprocess.run(
            ["lake", "env", "lean", tf_rel],
            cwd=str(LEAN_DIR),
            env=_lean_env(),
            capture_output=True,
            text=True,
            timeout=60,
        )
        combined = (p_t.stdout + "\n" + p_t.stderr).strip()
        first_err = next((ln for ln in combined.splitlines() if "error:" in ln), combined[:140])
        first_err = first_err.replace(str(common.REPO_ROOT) + "/", "")
        if first_err.startswith("tamper_tests/"):
            first_err = f"StkRewrite/{first_err}"
        exact_decide_refutation = bool(RE_KERNEL_DECIDE_FALSE.search(combined))
        tamper_results.append({
            "file": tf.name,
            "exit_code": p_t.returncode,
            "failed_as_expected": p_t.returncode != 0 and exact_decide_refutation,
            "exact_decide_refutation": exact_decide_refutation,
            "first_error": first_err,
        })

    g7_ok = len(tamper_results) >= 9 and all(t["failed_as_expected"] for t in tamper_results)
    record(
        "Gate7_LeanTamperTestsFail",
        g7_ok,
        {
            "total_tampers": len(tamper_results),
            "rejected_by_kernel": sum(1 for t in tamper_results if t["failed_as_expected"]),
            "results": tamper_results,
        },
    )

    # ------------------------------------------------------------------
    # Gate 8: Raw-XML Verbatim Evidence & Dynamically Computed Confusion Matrix
    # ------------------------------------------------------------------
    raw_evidence = {
        "newly_caught_live_defects": [
            {
                "id": "L89_para68_stk2_nr2",
                "bill": "L 89 § 7, nr. 6",
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00089", "§ 7", "6."),
                "statute": "LBK nr 1254 af 27/10/2025 (A20250125429.xml) § 68, stk. 2, nr. 2",
                "statute_xml": _extract_raw_para_snippet("A20250125429", "68", "§ 93, stk. 3"),
            },
            {
                "id": "L89_para97_nr2",
                "bill": "L 89 § 7, nr. 6",
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00089", "§ 7", "6."),
                "statute": "LBK nr 1254 af 27/10/2025 (A20250125429.xml) § 97, nr. 2",
                "statute_xml": _extract_raw_para_snippet("A20250125429", "97", "§ 93, stk. 3"),
            },
            {
                "id": "L106_para13_stk3",
                "bill": "L 106 § 4, nr. 27",
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00106", "§ 4", "27."),
                "statute": "LBK nr 1539 af 18/11/2025 (A20250153929.xml) § 13, stk. 3, 2. pkt.",
                "statute_xml": _extract_raw_para_snippet("A20250153929", "13", "§ 8 a, stk. 6"),
            },
            {
                "id": "L106_para13_stk9_noop_nr54",
                "bill": "L 106 § 4, nr. 51 & nr. 54",
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00106", "§ 4", "54."),
                "statute": "LBK nr 1539 af 18/11/2025 (A20250153929.xml) § 13, stk. 9",
                "statute_xml": _extract_raw_para_snippet("A20250153929", "13", "i medfør af stk. 6"),
            },
        ],
        "eliminated_fp_classes": [
            {
                "class": "L106_Sec4_nr61_repeal_and_insert_22_drift_FPs_and_1_HIGH_PARA_REPEAL_FP",
                "count_drift_fps_eliminated": 22,
                "count_high_para_repeal_fps_eliminated": 1,
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00106", "§ 4", "61."),
            },
            {
                "class": "L106_Sec4_nr46_stk_pair_shift_3_drift_FPs",
                "count_drift_fps_eliminated": 3,
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00106", "§ 4", "46."),
            },
            {
                "class": "L102_Sec1_nr3_stk_wrapped_para_174a_2_drift_FPs",
                "count_drift_fps_eliminated": 2,
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00102", "§ 1", "3."),
            },
            {
                "class": "L89_Sec1_nr3_fragment_external_context_1_drift_FP",
                "count_drift_fps_eliminated": 1,
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00089", "§ 1", "3."),
                "statute_xml": _extract_raw_para_snippet("A20260024229", "3", "§ 148 a, stk. 4"),
            },
            {
                "class": "L102_Sec1_nr6_fragment_external_context_1_drift_FP",
                "count_drift_fps_eliminated": 1,
                "bill_xml": _extract_raw_bill_nr_snippet("202612L00102", "§ 1", "6."),
                "statute_xml": _extract_raw_para_snippet("A20250129829", "721", "§ 10 b"),
            },
        ],
    }

    # Dynamically computed confusion matrix (zero hardcoded v2 metrics!)
    b_d_tp, b_d_fp, b_d_fn = PHASE_B_BASELINE["drift_internal_tp"], PHASE_B_BASELINE["drift_internal_fp"], PHASE_B_BASELINE["drift_internal_fn"]
    b_i_tp, b_i_fp, b_i_fn = PHASE_B_BASELINE["intra_statute_tp"], PHASE_B_BASELINE["intra_statute_fp"], PHASE_B_BASELINE["intra_statute_fn"]
    b_s_tp, b_s_fp, b_s_fn = PHASE_B_BASELINE["stk_shifts_tp"], PHASE_B_BASELINE["stk_shifts_fp"], PHASE_B_BASELINE["stk_shifts_fn"]
    v2_s_tp = total_shifts_in_linter
    v2_s_fn = max(0, cs["total_stk_shifts"] - v2_s_tp)
    v2_s_fp = max(0, v2_s_tp - cs["total_stk_shifts"])
    v2_hpr_fp = len(all_high_para_repeals)

    confusion_matrix = {
        "INFO_POST_LBK_DRIFT_internal_issues": {
            "baseline_phase_a": {
                "TP": b_d_tp, "FP": b_d_fp, "FN": b_d_fn,
                "FPR": b_d_fp / (b_d_tp + b_d_fp),
                "Precision": b_d_tp / (b_d_tp + b_d_fp),
            },
            "track7_lsf_linter_v2": {
                "TP": drift_tp, "FP": drift_fp, "FN": drift_fn,
                "FPR": drift_fpr,
                "Precision": drift_prec,
            },
            "delta_fp": drift_fp - b_d_fp,
        },
        "intra_statute_shift_alerts": {
            "baseline_phase_a": {
                "TP": b_i_tp, "FP": b_i_fp, "FN": b_i_fn,
                "Recall": b_i_tp / (b_i_tp + b_i_fn),
                "Precision": b_i_tp / (b_i_tp + b_i_fp),
            },
            "track7_lsf_linter_v2": {
                "TP": intra_tp, "FP": intra_fp, "FN": intra_fn,
                "Recall": intra_tp / (intra_tp + intra_fn) if (intra_tp + intra_fn) else 1.0,
                "Precision": intra_tp / (intra_tp + intra_fp) if (intra_tp + intra_fp) else 1.0,
            },
            "delta_tp": intra_tp - b_i_tp,
            "delta_fn": intra_fn - b_i_fn,
        },
        "stk_rykningsklausul_detection": {
            "baseline_phase_a": {
                "TP": b_s_tp, "FP": b_s_fp, "FN": b_s_fn,
                "Recall": b_s_tp / (b_s_tp + b_s_fn),
                "Precision": b_s_tp / (b_s_tp + b_s_fp),
            },
            "track7_lsf_linter_v2": {
                "TP": v2_s_tp, "FP": v2_s_fp, "FN": v2_s_fn,
                "Recall": v2_s_tp / (v2_s_tp + v2_s_fn) if (v2_s_tp + v2_s_fn) else 1.0,
                "Precision": v2_s_tp / (v2_s_tp + v2_s_fp) if (v2_s_tp + v2_s_fp) else 1.0,
            },
            "delta_tp": v2_s_tp - b_s_tp,
            "delta_fn": v2_s_fn - b_s_fn,
        },
        "HIGH_PARA_REPEAL_blast_radius": {
            "baseline_phase_a": {"TP": 0, "FP": PHASE_B_BASELINE["high_para_repeal_fp"], "FN": 0},
            "track7_lsf_linter_v2": {"TP": 0, "FP": v2_hpr_fp, "FN": 0},
            "delta_fp": v2_hpr_fp - PHASE_B_BASELINE["high_para_repeal_fp"],
        },
    }

    g8_ok = all(
        "[MISSING" not in str(v) and "[NOT FOUND" not in str(v)
        for v in raw_evidence["newly_caught_live_defects"] + raw_evidence["eliminated_fp_classes"]
    )
    record("Gate8_RawXmlEvidenceVerified", g8_ok, {"defect_quotes": len(raw_evidence["newly_caught_live_defects"]), "fp_class_quotes": len(raw_evidence["eliminated_fp_classes"])})

    # ------------------------------------------------------------------
    # Gate 9: Adversarial Composition, Grammar & No-Op Tests
    # ------------------------------------------------------------------
    adv_checks = _run_adversarial_tests(corpus, bill_results, cat)
    g9_ok = all(adv_checks.values())
    record("Gate9_AdversarialCompositionAndGrammar", g9_ok, adv_checks)

    # ------------------------------------------------------------------
    # Gate 10: Runtime (< 60 s) & Build Size (< 100 MB)
    # ------------------------------------------------------------------
    total_secs = round(time.monotonic() - t0, 3)
    size_mb = round(_dir_size_bytes(BUILD_DIR) / (1024 * 1024), 2)
    g10_ok = total_secs < 60.0 and size_mb < 100.0
    record("Gate10_RuntimeAndSizeBudget", g10_ok, {"runtime_s": total_secs, "build_dir_mb": size_mb})

    report_payload = {
        "verdict": "PASS" if all_pass else "FAIL",
        "runtime_seconds": total_secs,
        "build_dir_mb": size_mb,
        "gates": gates,
        "confusion_matrix": confusion_matrix,
        "axiom_audit_summary": {
            "total_theorems": len(all_theorems),
            "audited_theorems": len(audited_theorems),
            "breakdown": dict(sorted(axiom_breakdown.items())),
            "disallowed_axioms": bad_axioms,
        },
        "raw_evidence": raw_evidence,
    }
    (common.RESULTS_V2_DIR / "stk_rewrite_confusion_matrix.json").write_text(
        json.dumps(report_payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    print(f"\n=== OVERALL FAST-FALSIFIER VERDICT: {'PASS' if all_pass else 'FAIL'} ({total_secs:.2f}s, {size_mb:.2f} MB) ===")
    return 0 if all_pass else 1


if __name__ == "__main__":
    raise SystemExit(main())
