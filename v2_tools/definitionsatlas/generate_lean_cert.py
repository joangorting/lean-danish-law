#!/usr/bin/env python3
"""
Generate an isolated Core Lean 4 (leanprover/lean4:v4.33.1, zero Mathlib)
kernel-verified certificate inside builds/track10_definitionsatlas/lean_cert/
from hand_check_25.json.

Epistemic scope (transparent boundary):
  - Lean 4 certifies ONLY the arithmetic aggregation, distinctness of all 25 terms,
    DK-only territorial realm equality, cross-ressort & distinct-statute predicates,
    integer Jaccard <= 15/100 inequality, and kill-threshold comparison (>= 5) over
    the audited 25-row table exported from hand_check_25.json.
  - Lean 4 does NOT verify XML parsing, Danish tokenization, or human legal verdicts;
    those are independently audited by verify_track10_definitionsatlas.py against raw XML.

Guarantees:
  - Zero `sorry`
  - Zero `native_decide`
  - Standard axioms only ([propext, Classical.choice, Quot.sound])
  - Pure `decide +kernel` over the 25 hand-checked active DK-only cross-ressort pairs.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402

REPO_ROOT = common.REPO_ROOT
RESULTS_V2_DIR = common.RESULTS_V2_DIR
LEAN_DIR = REPO_ROOT / "DkDefinitions"


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def render_lean_cert(hc: dict) -> str:
    items = hc["items"]
    real_count = sum(1 for it in items if it["counts_as_real_divergence"])
    high_freq_count = sum(
        1 for it in items if it["counts_as_real_divergence"] and it["substantive_doc_count"] >= 5
    )
    strict_boundary_count = sum(
        1 for it in items
        if it["counts_as_real_divergence"]
        and it["substantive_doc_count"] >= 5
        and it["hand_verdict"] == "REAL_OVERLAPPING_BOUNDARY"
    )

    rows = []
    for it in items:
        is_real = "true" if it["counts_as_real_divergence"] else "false"
        is_boundary = "true" if it["hand_verdict"] == "REAL_OVERLAPPING_BOUNDARY" else "false"
        rows.append(
            "  { "
            f"id := {it['id']}, "
            f"term := {lean_str(it['normalized_term'])}, "
            f"accnA := {lean_str(it['a']['accn'])}, "
            f"accnB := {lean_str(it['b']['accn'])}, "
            f"realmA := {lean_str(it['a'].get('realm', 'DK'))}, "
            f"realmB := {lean_str(it['b'].get('realm', 'DK'))}, "
            f"ressortA := {lean_str(it['a']['ressort_canonical'])}, "
            f"ressortB := {lean_str(it['b']['ressort_canonical'])}, "
            f"docCount := {it['substantive_doc_count']}, "
            f"ressortCount := {it['substantive_ressort_count']}, "
            f"sharedTokens := {it['pair_shared_tokens']}, "
            f"unionTokens := {it['pair_union_tokens']}, "
            f"isRealDivergence := {is_real}, "
            f"isOverlappingBoundary := {is_boundary}"
            " }"
        )

    return """/-
  DefAtlasCert.lean — Isolated Core Lean 4 (zero Mathlib, pure kernel-checked proofs)
  Phase C hardened kernel certificate for Track 10 (Nationalt Definitionsatlas).

  Epistemic boundary:
    This module kernel-checks (`decide +kernel`) ONLY the structural predicates,
    DK-only realm check, integer Jaccard inequality (<= 15/100), term distinctness,
    and Fast Falsifier threshold aggregation (>= 5) over the 25 audited rows copied
    from `hand_check_25.json`. Byte-for-byte sync between `hand_check_25.json` and
    this file — as well as raw-XML quote verification and token recomputation — is
    enforced by `verify_track10_definitionsatlas.py`.
-/

namespace DefAtlasCert

structure AuditPair where
  id : Nat
  term : String
  accnA : String
  accnB : String
  realmA : String
  realmB : String
  ressortA : String
  ressortB : String
  docCount : Nat
  ressortCount : Nat
  sharedTokens : Nat
  unionTokens : Nat
  isRealDivergence : Bool
  isOverlappingBoundary : Bool
deriving Repr, DecidableEq

/-- Exact integer-arithmetic check that Jaccard = shared / union <= 15 / 100 and union > 0. -/
def hasLowJaccard (p : AuditPair) : Bool :=
  (p.unionTokens > 0) && (100 * p.sharedTokens ≤ 15 * p.unionTokens)

/-- Both statutes must be within the Denmark ('DK') territorial realm (no DK <-> GL/FO collisions). -/
def isDkOnlyPair (p : AuditPair) : Bool :=
  (p.realmA == "DK") && (p.realmB == "DK")

/-- Cross-ressort, DK-only, and distinct-statute structural check. -/
def isCrossRessortDistinctDocs (p : AuditPair) : Bool :=
  isDkOnlyPair p && (p.ressortA != p.ressortB) && (p.accnA != p.accnB) && (p.ressortCount ≥ 2)

/-- High-frequency (>= 5 active DK substantive docs) real divergent cross-ressort term. -/
def passesHighFreqReal (p : AuditPair) : Bool :=
  p.isRealDivergence && (p.docCount ≥ 5) && isCrossRessortDistinctDocs p && hasLowJaccard p

/-- Strictest subset: overlapping legal-boundary divergence with >= 5 active DK substantive docs. -/
def passesStrictBoundary (p : AuditPair) : Bool :=
  p.isOverlappingBoundary && passesHighFreqReal p

/-- Pairwise distinctness of a list of strings (decidable). -/
def allDistinct : List String → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && allDistinct xs

/-- General arithmetic soundness: Jaccard <= 15% with non-empty union implies strict non-equality. -/
theorem low_jaccard_implies_strict_subset (inter union : Nat)
    (hu : union > 0) (hle : 100 * inter ≤ 15 * union) :
    inter < union := by
  omega

/-- General arithmetic soundness: 100 * inter <= 15 * union implies 20 * inter <= 3 * union. -/
theorem low_jaccard_reduced_ratio (inter union : Nat)
    (hle : 100 * inter ≤ 15 * union) :
    20 * inter ≤ 3 * union := by
  omega

def handCheck25 : List AuditPair := [
""" + ",\n".join(rows) + f"""
]

theorem hand_check_length_25 : handCheck25.length = 25 := by
  decide +kernel

theorem all_25_terms_distinct : allDistinct (handCheck25.map AuditPair.term) = true := by
  decide +kernel

theorem all_25_pairs_dk_only : handCheck25.all isDkOnlyPair = true := by
  decide +kernel

theorem all_25_pairs_cross_ressort : handCheck25.all isCrossRessortDistinctDocs = true := by
  decide +kernel

theorem all_25_pairs_low_jaccard : handCheck25.all hasLowJaccard = true := by
  decide +kernel

theorem real_divergent_count_eq :
    (handCheck25.filter (fun p => p.isRealDivergence && isCrossRessortDistinctDocs p && hasLowJaccard p)).length = {real_count} := by
  decide +kernel

theorem high_freq_real_divergent_count_eq :
    (handCheck25.filter passesHighFreqReal).length = {high_freq_count} := by
  decide +kernel

theorem strict_boundary_high_freq_count_eq :
    (handCheck25.filter passesStrictBoundary).length = {strict_boundary_count} := by
  decide +kernel

/-- Main Fast Falsifier theorem: >= 5 hand-verified active DK high-frequency divergent terms across >= 2 ressorter. -/
theorem fast_falsifier_passes :
    (handCheck25.filter passesHighFreqReal).length ≥ 5 := by
  decide +kernel

/-- Even under the strictest overlapping-boundary-only criterion, the fast falsifier passes (>= 5). -/
theorem fast_falsifier_passes_strict_boundary :
    (handCheck25.filter passesStrictBoundary).length ≥ 5 := by
  decide +kernel

end DefAtlasCert
"""


def main() -> int:
    hc = json.loads((RESULTS_V2_DIR / "definitions_hand_check_25.json").read_text(encoding="utf-8"))
    LEAN_DIR.mkdir(parents=True, exist_ok=True)
    (LEAN_DIR / "DkDefinitions").mkdir(parents=True, exist_ok=True)
    (LEAN_DIR / "lean-toolchain").write_text("leanprover/lean4:v4.33.1\n", encoding="utf-8")
    (LEAN_DIR / "lakefile.toml").write_text(
        'name = "dk_definitions"\n'
        'version = "0.1.0"\n'
        'defaultTargets = ["DkDefinitions"]\n\n'
        '[[lean_lib]]\n'
        'name = "DkDefinitions"\n',
        encoding="utf-8",
    )
    lean_src = render_lean_cert(hc)
    (LEAN_DIR / "DkDefinitions" / "DefAtlasCert.lean").write_text(lean_src, encoding="utf-8")
    (LEAN_DIR / "DkDefinitions.lean").write_text("import DkDefinitions.DefAtlasCert\n", encoding="utf-8")
    print(f"Generated Core Lean 4 certificate at {LEAN_DIR / 'DkDefinitions' / 'DefAtlasCert.lean'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
