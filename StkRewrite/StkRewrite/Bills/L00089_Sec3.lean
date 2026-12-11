/-
  StkRewrite/Bills/L00089_Sec3.lean
  Auto-generated from 202612L00089.xml (L 89 § 3 -> A20260064229 LBK nr 642 af 01/07/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00089_Sec3

open StkRewrite

def baseAddrs : List Addr :=
  [
    (384, 1), (384, 2), (384, 3), (6720, 1)
  ]

def ops : List RewriteOp :=
  [
    .stkRepeal 384 [3],  -- nr.1 § 12
    .paraInsert [(385, 1), (385, 2), (385, 3)],  -- nr.2
    .paraInsert [(4993, 1), (4993, 2)],  -- nr.5
    .paraRepealAndInsert [6720] [(6720, 1), (6720, 2)]  -- nr.6
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (384, 1), (384, 2)
  ]

theorem ops_well_formed :
    opsWellFormed ops = true := by
  decide

theorem surviving_injective :
    survivingInjective finalState = true := by
  decide

theorem surviving_injective_prop :
    ∀ a ∈ survivingPre finalState, ∀ b ∈ survivingPre finalState,
      destOf (finalState.mapPre a) = destOf (finalState.mapPre b) → a = b :=
  survivingInjective_sound finalState surviving_injective

theorem exact_surviving_image :
    hasExpectedImage finalState expectedSurvivingImage = true := by
  decide

theorem inserted_disjoint :
    insertedDisjoint finalState = true := by
  decide

theorem inserted_disjoint_prop :
    ∀ a ∈ survivingImage finalState, ∀ b ∈ finalState.inserted, a ≠ b :=
  insertedDisjoint_sound finalState inserted_disjoint

theorem post_space_valid :
    postAddressSpaceValid finalState = true := by
  decide

/-- Repeal-and-insert nr.6: § 210, stk. 1 exists in post-bill state -/
theorem replace_insert_nr6_p210_exists :
    postExists finalState (6720, 1) = true := by
  decide

end StkRewrite.Bills.L00089_Sec3
