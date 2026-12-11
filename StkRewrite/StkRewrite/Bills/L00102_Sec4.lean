/-
  StkRewrite/Bills/L00102_Sec4.lean
  Auto-generated from 202612L00102.xml (L 102 § 4 -> A20260011829 LBK nr 118 af 12/01/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00102_Sec4

open StkRewrite

def baseAddrs : List Addr :=
  [
    (3809, 1), (3809, 2), (3809, 3), (3809, 4), (3809, 5)
  ]

def ops : List RewriteOp :=
  [
    .stkRepeal 3809 [2],  -- nr.3 § 119 a
    .stkShiftRange 3809 3 5 2 4  -- nr.3 § 119 a: Stk. 3-5 bliver herefter stk. 2-4
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (3809, 1), (3809, 2), (3809, 3), (3809, 4)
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

/-- STK_SHIFT_RANGE_DASH: § 119 a, stk. 3 -> stk. 2 (Stk. 3-5 bliver herefter stk. 2-4) -/
theorem shift_nr3_p119_a_stk3 :
    finalState.mapPre (3809, 3) = .shifted (3809, 2) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 119 a, stk. 4 -> stk. 3 (Stk. 3-5 bliver herefter stk. 2-4) -/
theorem shift_nr3_p119_a_stk4 :
    finalState.mapPre (3809, 4) = .shifted (3809, 3) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 119 a, stk. 5 -> stk. 4 (Stk. 3-5 bliver herefter stk. 2-4) -/
theorem shift_nr3_p119_a_stk5 :
    finalState.mapPre (3809, 5) = .shifted (3809, 4) (-1) := by
  decide

end StkRewrite.Bills.L00102_Sec4
