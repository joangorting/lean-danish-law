/-
  StkRewrite/Bills/L00103_Sec3.lean
  Auto-generated from 202612L00103.xml (L 103 § 3 -> A20250077629 LBK nr 776 af 18/06/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00103_Sec3

open StkRewrite

def baseAddrs : List Addr :=
  [
    (16096, 1)
  ]

def ops : List RewriteOp :=
  [
    .paraRepealAndInsert [16096] [(16096, 1), (16096, 2)]  -- nr.3
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  []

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

/-- Repeal-and-insert nr.3: § 503, stk. 1 exists in post-bill state -/
theorem replace_insert_nr3_p503_exists :
    postExists finalState (16096, 1) = true := by
  decide

end StkRewrite.Bills.L00103_Sec3
