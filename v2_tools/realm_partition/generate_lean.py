#!/usr/bin/env python3
"""
Step 2 — Core Lean 4 Realm Partition Generator + Tamper Tests
=============================================================
Reads `instrument_identity.json` (10,142 instruments) and generates:
  - `lean_realm/RealmPartition/Data.lean`
      Compact balanced BSTs (`dkTree`, `glTree`, `foTree`, `corpusTree`),
      kernel-checked `by decide` proofs of sorting, pairwise disjointness,
      exact union covering, and cardinality = 10,142, assembling the master
      theorem `dk_gl_fo_partition_verified` + `#print axioms`.
  - `lean_realm/tamper_tests/` (5 negative controls that MUST FAIL Lean's kernel):
      1. `tamper_duplicate_accn.lean`      — duplicate accession ID inside `glTree`
      2. `tamper_overlap_dk_gl.lean`       — instrument in both `dkTree` and `glTree`
      3. `tamper_overlap_gl_fo.lean`       — instrument in both `glTree` and `foTree`
      4. `tamper_missing_instrument.lean`  — cardinality dropped to 10,141 != 10,142
      5. `tamper_uncovered_corpus_id.lean` — `corpusTree` not covered when 1 ID removed from `foTree`
"""
from __future__ import annotations

import json
import re
import time
import sys
from pathlib import Path

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

IDENTITY_PATH = BUILD_DIR / "instrument_identity.json"
LEAN_DIR = common.REPO_ROOT / "RealmPartition"
DATA_LEAN = LEAN_DIR / "RealmPartition" / "Data.lean"
TAMPER_DIR = LEAN_DIR / "tamper_tests"


def encode_accn(accn: str) -> int:
    m = re.match(r"^([AB])(\d{11})$", accn)
    if not m:
        raise ValueError(f"Invalid accession format: {accn}")
    pv = 1 if m.group(1) == "A" else 2
    return pv * 100_000_000_000 + int(m.group(2))


def build_balanced_bst(sorted_ids: list[int]) -> str:
    """Serialize a strictly sorted list of Nat IDs as a balanced Lean `BST` term."""
    if not sorted_ids:
        return "L"
    mid = len(sorted_ids) // 2
    left = build_balanced_bst(sorted_ids[:mid])
    right = build_balanced_bst(sorted_ids[mid + 1 :])
    k = sorted_ids[mid]
    if left == "L" and right == "L":
        return f"(S {k})"
    return f"(N {left} {k} {right})"


def build_split_bst(
    sorted_ids: list[int], prefix: str, split_depth: int = 4, public_subs: bool = False
) -> tuple[list[str], str, list[tuple[str, list[int]]], object]:
    """Split a large balanced BST at `split_depth` into separate small Lean `def`s
    so each definition and its `by decide` kernel check compiles rapidly under
    default Lean 4 heartbeats."""
    defs: list[str] = []
    sub_slices: list[tuple[str, list[int]]] = []
    counter = [0]
    vis = "" if public_subs else "private "

    def rec(xs: list[int], depth: int) -> tuple[str, object]:
        if not xs:
            return "L", ("leaf",)
        if depth == 0:
            idx = counter[0]
            counter[0] += 1
            name = f"{prefix}_{idx}"
            defs.append(f"{vis}def {name} : BST :=\n  {build_balanced_bst(xs)}")
            sub_slices.append((name, xs))
            return name, ("sub", name)
        mid = len(xs) // 2
        left_term, left_node = rec(xs[:mid], depth - 1)
        right_term, right_node = rec(xs[mid + 1 :], depth - 1)
        return f"(N {left_term} {xs[mid]} {right_term})", ("node", left_node, xs[mid], right_node)

    root_expr, spine = rec(sorted_ids, split_depth)
    return defs, root_expr, sub_slices, spine


def build_spine_proof(spine: object, lemma_name: str, sub_thm_suffix: str) -> str:
    """Assemble a kernel proof over a split BST spine using `BST.allIn_node` / `BST.allIn3_node`."""
    tag = spine[0]
    if tag == "leaf":
        return "rfl"
    if tag == "sub":
        return f"{spine[1]}_{sub_thm_suffix}"
    _, left_node, _k, right_node = spine
    lp = build_spine_proof(left_node, lemma_name, sub_thm_suffix)
    rp = build_spine_proof(right_node, lemma_name, sub_thm_suffix)
    return f"({lemma_name} (by decide) {lp} {rp})"


def build_tampered_dup_bst(sorted_ids: list[int]) -> str:
    """Inject a duplicate key into a balanced BST (breaks strict sorting / Nodup)."""
    dup_list = sorted_ids[:10] + [sorted_ids[10], sorted_ids[10]] + sorted_ids[11:]
    return build_balanced_bst(dup_list)


def generate() -> dict:
    t0 = time.time()
    identity = json.loads(IDENTITY_PATH.read_text(encoding="utf-8"))

    dk_ids = sorted(encode_accn(a) for a, v in identity.items() if v["jurisdiction"] == "DK")
    gl_ids = sorted(encode_accn(a) for a, v in identity.items() if v["jurisdiction"] == "GL")
    fo_ids = sorted(encode_accn(a) for a, v in identity.items() if v["jurisdiction"] == "FO")
    all_ids = sorted(encode_accn(a) for a in identity.keys())

    assert len(dk_ids) + len(gl_ids) + len(fo_ids) == 10142
    assert len(all_ids) == 10142
    assert len(set(dk_ids) & set(gl_ids)) == 0
    assert len(set(dk_ids) & set(fo_ids)) == 0
    assert len(set(gl_ids) & set(fo_ids)) == 0

    corpus_sub_defs, corpus_term, corpus_slices, corpus_spine = build_split_bst(
        all_ids, "corpusSub", split_depth=4, public_subs=True
    )
    corpus_sub_block = "\n\n".join(corpus_sub_defs)
    dk_sub_defs, dk_term, dk_slices, dk_spine = build_split_bst(
        dk_ids, "dkSub", split_depth=4, public_subs=False
    )
    dk_sub_block = "\n\n".join(dk_sub_defs)
    gl_term = build_balanced_bst(gl_ids)
    fo_term = build_balanced_bst(fo_ids)

    corpus_sub_thms = "\n".join(
        f"private theorem {name}_in_union : {name}.allIn3 dkTree glTree foTree = true := by decide"
        for name, _ in corpus_slices
    )
    dk_sub_thms = "\n".join(
        f"private theorem {name}_in_corpus : {name}.allIn corpusTree = true := by decide"
        for name, _ in dk_slices
    )
    corpus_cov_proof = build_spine_proof(corpus_spine, "BST.allIn3_node", "in_union")
    dk_in_corpus_proof = build_spine_proof(dk_spine, "BST.allIn_node", "in_corpus")

    # Locate which corpusSub slice contains the dropped FO instrument for Tamper 5
    dropped_fo_id = fo_ids[-1]
    dropped_corpus_sub = next(
        name for name, xs in corpus_slices if dropped_fo_id in xs
    )

    lean_code = f"""import RealmPartition.Basic

/-!
# RealmPartition.Data — Auto-Generated Kernel-Verified DK/GL/FO Partition (10,142 Instruments)

Generated deterministically from `instrument_identity.json`.
Partition sizes: DK = {len(dk_ids)}, GL = {len(gl_ids)}, FO = {len(fo_ids)}, Total = {len(all_ids)}.
Proves exact set-theoretic partition equality `corpusTree = dkTree ⊔ glTree ⊔ foTree`.
Zero Mathlib, zero `sorry`, zero `native_decide`, standard Lean 4 axioms only.
-/

namespace RealmPartition

private abbrev L : BST := BST.leaf
private abbrev N (l : BST) (k : AccnId) (r : BST) : BST := BST.node l k r
private abbrev S (k : AccnId) : BST := BST.node BST.leaf k BST.leaf

{corpus_sub_block}

/-- Balanced sorted BST of all {len(all_ids)} instruments in the frozen Tier-2 corpus. -/
def corpusTree : BST :=
  {corpus_term}

{dk_sub_block}

/-- Balanced sorted BST of all {len(dk_ids)} Metropolitan Denmark (DK) instruments. -/
def dkTree : BST :=
  {dk_term}

/-- Balanced sorted BST of all {len(gl_ids)} Greenland (GL) instruments. -/
def glTree : BST :=
  {gl_term}

/-- Balanced sorted BST of all {len(fo_ids)} Faroe Islands (FO) instruments. -/
def foTree : BST :=
  {fo_term}

/-- Total realm lookup function for the frozen 10,142-instrument corpus. -/
def lookupRealm (k : AccnId) : Option Realm :=
  realmOf dkTree glTree foTree k

/-- String-level lookup convenience wrapper. -/
def lookupRealmStr (accn : String) : Option Realm :=
  match encodeAccn accn with
  | some k => lookupRealm k
  | none => none

-- Kernel-verified sorting & duplicate-freeness proofs (`by decide`)
theorem corpusTree_isSorted : corpusTree.isSorted = true := by decide
theorem dkTree_isSorted : dkTree.isSorted = true := by decide
theorem glTree_isSorted : glTree.isSorted = true := by decide
theorem foTree_isSorted : foTree.isSorted = true := by decide

-- Kernel-verified pairwise disjointness proofs (`by decide`)
theorem gl_disjoint_dk : glTree.allNotIn dkTree = true := by decide
theorem fo_disjoint_dk : foTree.allNotIn dkTree = true := by decide
theorem fo_disjoint_gl : foTree.allNotIn glTree = true := by decide

-- Kernel-verified exact union covering proofs (`corpusTree = dkTree ∪ glTree ∪ foTree`, `by decide`)
{corpus_sub_thms}
theorem corpus_covered_by_partition : corpusTree.allIn3 dkTree glTree foTree = true :=
  {corpus_cov_proof}

{dk_sub_thms}
theorem dk_subset_corpus : dkTree.allIn corpusTree = true :=
  {dk_in_corpus_proof}
theorem gl_subset_corpus : glTree.allIn corpusTree = true := by decide
theorem fo_subset_corpus : foTree.allIn corpusTree = true := by decide

-- Kernel-verified exact cardinality proofs (`by decide`)
theorem corpus_cardinality : corpusTree.size = 10142 := by decide
theorem partition_cardinality_sum : dkTree.size + glTree.size + foTree.size = 10142 := by decide
theorem dk_cardinality : dkTree.size = {len(dk_ids)} := by decide
theorem gl_cardinality : glTree.size = {len(gl_ids)} := by decide
theorem fo_cardinality : foTree.size = {len(fo_ids)} := by decide

/-- Master Kernel-Verified Realm Partition Theorem over all 10,142 Danish legal instruments. -/
theorem dk_gl_fo_partition_verified :
    PartitionCertificate corpusTree dkTree glTree foTree 10142 :=
  verify_partition
    corpusTree dkTree glTree foTree 10142
    corpusTree_isSorted
    dkTree_isSorted
    glTree_isSorted
    foTree_isSorted
    gl_disjoint_dk
    fo_disjoint_dk
    fo_disjoint_gl
    corpus_covered_by_partition
    dk_subset_corpus
    gl_subset_corpus
    fo_subset_corpus
    corpus_cardinality
    partition_cardinality_sum

-- Concrete spot-check theorems verified by kernel reduction (`by decide`):
-- Straffeloven (A20250129429) -> DK
theorem straffeloven_is_DK : lookupRealmStr "A20250129429" = some Realm.DK := by decide
-- Spiralsagen compensation act (A20260072230, § 19 excludes GL/FO) -> DK
theorem spiralsagen_is_DK : lookupRealmStr "A20260072230" = some Realm.DK := by decide
-- Kriminallov for Grønland (A20250101629) -> GL
theorem kriminallov_gl_is_GL : lookupRealmStr "A20250101629" = some Realm.GL := by decide
-- Retsplejelov for Færøerne (A20250045729) -> FO
theorem retsplejelov_fo_is_FO : lookupRealmStr "A20250045729" = some Realm.FO := by decide
-- Title-less Kriminalforsorgen i Grønland order (B20090117605) -> GL
theorem tilbageholdte_gl_is_GL : lookupRealmStr "B20090117605" = some Realm.GL := by decide
-- FO+GL aviation insurance order (B20050027105) -> FO
theorem flyvning_gl_fo_is_FO : lookupRealmStr "B20050027105" = some Realm.FO := by decide
-- Faroese BL 5-44 aviation repeal (B20180910105) -> FO
theorem bl544_fo_is_FO : lookupRealmStr "B20180910105" = some Realm.FO := by decide

end RealmPartition

#print axioms RealmPartition.dk_gl_fo_partition_verified
"""
    DATA_LEAN.write_text(lean_code, encoding="utf-8")

    # Generate 4 negative-control tamper tests that MUST FAIL Lean's kernel
    TAMPER_DIR.mkdir(parents=True, exist_ok=True)

    # Tamper 1: Duplicate accession number inside GL tree
    t1_tree = build_tampered_dup_bst(gl_ids)
    (TAMPER_DIR / "tamper_duplicate_accn.lean").write_text(
        f"""import RealmPartition.Basic
open RealmPartition
private abbrev L : BST := BST.leaf
private abbrev N (l : BST) (k : AccnId) (r : BST) : BST := BST.node l k r
private abbrev S (k : AccnId) : BST := BST.node BST.leaf k BST.leaf
def tamperedGlTree : BST := {t1_tree}
-- MUST FAIL: duplicate accession number violates strict BST sorting / Nodup
theorem must_fail_duplicate : tamperedGlTree.isSorted = true := by decide
""",
        encoding="utf-8",
    )

    # Tamper 2: Straffeloven (A20250129429) placed in BOTH dkTree and glTree
    straff_id = encode_accn("A20250129429")
    gl_with_straff = sorted(gl_ids + [straff_id])
    t2_tree = build_balanced_bst(gl_with_straff)
    (TAMPER_DIR / "tamper_overlap_dk_gl.lean").write_text(
        f"""import RealmPartition.Data
open RealmPartition
private abbrev L : BST := BST.leaf
private abbrev N (l : BST) (k : AccnId) (r : BST) : BST := BST.node l k r
private abbrev S (k : AccnId) : BST := BST.node BST.leaf k BST.leaf
def tamperedGlWithStraff : BST := {t2_tree}
-- MUST FAIL: A20250129429 appears in both dkTree and tamperedGlWithStraff
theorem must_fail_overlap_dk_gl : tamperedGlWithStraff.allNotIn dkTree = true := by decide
""",
        encoding="utf-8",
    )

    # Tamper 3: Retsplejelov for Færøerne (A20250045729) placed in BOTH glTree and foTree
    fo_rp_id = encode_accn("A20250045729")
    gl_with_fo = sorted(gl_ids + [fo_rp_id])
    t3_tree = build_balanced_bst(gl_with_fo)
    (TAMPER_DIR / "tamper_overlap_gl_fo.lean").write_text(
        f"""import RealmPartition.Data
open RealmPartition
private abbrev L : BST := BST.leaf
private abbrev N (l : BST) (k : AccnId) (r : BST) : BST := BST.node l k r
private abbrev S (k : AccnId) : BST := BST.node BST.leaf k BST.leaf
def tamperedGlWithFo : BST := {t3_tree}
-- MUST FAIL: A20250045729 appears in both foTree and tamperedGlWithFo
theorem must_fail_overlap_gl_fo : foTree.allNotIn tamperedGlWithFo = true := by decide
""",
        encoding="utf-8",
    )

    # Tamper 4: Drop one instrument from foTree (cardinality 10,141 != 10,142)
    fo_dropped = fo_ids[:-1]
    t4_tree = build_balanced_bst(fo_dropped)
    (TAMPER_DIR / "tamper_missing_instrument.lean").write_text(
        f"""import RealmPartition.Data
open RealmPartition
private abbrev L : BST := BST.leaf
private abbrev N (l : BST) (k : AccnId) (r : BST) : BST := BST.node l k r
private abbrev S (k : AccnId) : BST := BST.node BST.leaf k BST.leaf
def tamperedFoMissing : BST := {t4_tree}
-- MUST FAIL: missing 1 instrument breaks exact 10,142 cardinality
theorem must_fail_cardinality : dkTree.size + glTree.size + tamperedFoMissing.size = 10142 := by decide
""",
        encoding="utf-8",
    )

    # Tamper 5: Drop one instrument from foTree and verify exact union covering fails
    (TAMPER_DIR / "tamper_uncovered_corpus_id.lean").write_text(
        f"""import RealmPartition.Data
open RealmPartition
private abbrev L : BST := BST.leaf
private abbrev N (l : BST) (k : AccnId) (r : BST) : BST := BST.node l k r
private abbrev S (k : AccnId) : BST := BST.node BST.leaf k BST.leaf
def tamperedFoUncovered : BST := {t4_tree}
-- MUST FAIL: dropping 1 FO instrument ({dropped_fo_id}) leaves an uncovered corpus ID in {dropped_corpus_sub}
theorem must_fail_covering : {dropped_corpus_sub}.allIn3 dkTree glTree tamperedFoUncovered = true := by decide
""",
        encoding="utf-8",
    )

    print(
        f"Generated {DATA_LEAN.name} ({DATA_LEAN.stat().st_size / 1024:.1f} KB) + 5 tamper tests in {time.time() - t0:.2f}s"
    )
    return {
        "dk_count": len(dk_ids),
        "gl_count": len(gl_ids),
        "fo_count": len(fo_ids),
        "total_count": len(all_ids),
        "data_lean_bytes": DATA_LEAN.stat().st_size,
    }


if __name__ == "__main__":
    generate()
