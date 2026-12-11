/-
  StkRewrite/Bills/L00110_Sec1.lean
  Auto-generated from 202612L00110.xml (L 110 § 1 -> A20240101429 LBK nr 1014 af 27/08/2024)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00110_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  [
    (672, 1), (672, 2), (672, 3), (672, 4), (672, 5), (672, 6), (672, 7), (672, 8)
  ]

def ops : List RewriteOp :=
  [
    .paraInsert [(36, 1), (36, 2)],  -- nr.1
    .stkShiftRange 672 2 8 3 9,  -- nr.2 § 21: Stk. 2-8 bliver herefter stk. 3-9
    .stkInsert 672 [2]  -- nr.2 § 21
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (672, 1), (672, 3), (672, 4), (672, 5), (672, 6), (672, 7), (672, 8), (672, 9)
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

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 2 -> stk. 3 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk2 :
    finalState.mapPre (672, 2) = .shifted (672, 3) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 3 -> stk. 4 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk3 :
    finalState.mapPre (672, 3) = .shifted (672, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 4 -> stk. 5 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk4 :
    finalState.mapPre (672, 4) = .shifted (672, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 5 -> stk. 6 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk5 :
    finalState.mapPre (672, 5) = .shifted (672, 6) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 6 -> stk. 7 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk6 :
    finalState.mapPre (672, 6) = .shifted (672, 7) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 7 -> stk. 8 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk7 :
    finalState.mapPre (672, 7) = .shifted (672, 8) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 21, stk. 8 -> stk. 9 (Stk. 2-8 bliver herefter stk. 3-9) -/
theorem shift_nr2_p21_stk8 :
    finalState.mapPre (672, 8) = .shifted (672, 9) 1 := by
  decide

end StkRewrite.Bills.L00110_Sec1
