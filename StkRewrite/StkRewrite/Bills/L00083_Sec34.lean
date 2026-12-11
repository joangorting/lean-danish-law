/-
  StkRewrite/Bills/L00083_Sec34.lean
  Auto-generated from 202612L00083.xml (L 83 § 34 -> A20250129829 LBK nr 1298 af 07/11/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00083_Sec34

open StkRewrite

def baseAddrs : List Addr :=
  [
    (3360, 1), (3360, 2), (3360, 3), (3360, 4), (8320, 1), (8320, 2), (8320, 3), (8320, 4),
    (8320, 5), (8320, 6), (8320, 7), (8320, 8), (8320, 9), (8320, 10), (8320, 11)
  ]

def ops : List RewriteOp :=
  [
    .stkInsert 3360 [5],  -- nr.1 § 105
    .stkShiftRange 8320 8 11 9 12,  -- nr.3 § 260: Stk. 8-11 bliver herefter stk. 9-12
    .stkInsert 8320 [8]  -- nr.3 § 260
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (3360, 1), (3360, 2), (3360, 3), (3360, 4), (8320, 1), (8320, 2), (8320, 3), (8320, 4),
    (8320, 5), (8320, 6), (8320, 7), (8320, 9), (8320, 10), (8320, 11), (8320, 12)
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

/-- STK_SHIFT_RANGE_DASH: § 260, stk. 8 -> stk. 9 (Stk. 8-11 bliver herefter stk. 9-12) -/
theorem shift_nr3_p260_stk8 :
    finalState.mapPre (8320, 8) = .shifted (8320, 9) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 260, stk. 9 -> stk. 10 (Stk. 8-11 bliver herefter stk. 9-12) -/
theorem shift_nr3_p260_stk9 :
    finalState.mapPre (8320, 9) = .shifted (8320, 10) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 260, stk. 10 -> stk. 11 (Stk. 8-11 bliver herefter stk. 9-12) -/
theorem shift_nr3_p260_stk10 :
    finalState.mapPre (8320, 10) = .shifted (8320, 11) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 260, stk. 11 -> stk. 12 (Stk. 8-11 bliver herefter stk. 9-12) -/
theorem shift_nr3_p260_stk11 :
    finalState.mapPre (8320, 11) = .shifted (8320, 12) 1 := by
  decide

end StkRewrite.Bills.L00083_Sec34
