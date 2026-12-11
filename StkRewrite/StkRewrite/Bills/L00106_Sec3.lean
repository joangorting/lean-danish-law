/-
  StkRewrite/Bills/L00106_Sec3.lean
  Auto-generated from 202612L00106.xml (L 106 § 3 -> A20260046129 LBK nr 461 af 26/04/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00106_Sec3

open StkRewrite

def baseAddrs : List Addr :=
  [
    (5664, 1), (5664, 2), (5664, 3), (5664, 4), (6176, 1), (6176, 2), (6176, 3), (6176, 4),
    (6176, 5), (6176, 6), (6176, 7), (6176, 8), (6176, 9), (6176, 10), (6176, 11), (6176, 12),
    (6176, 13), (6176, 14)
  ]

def ops : List RewriteOp :=
  [
    .stkInsert 5664 [5],  -- nr.2 § 177
    .stkRepeal 6176 [5, 6],  -- nr.6 § 193
    .stkShiftRange 6176 7 14 5 12,  -- nr.6 § 193: Stk. 7-14 bliver herefter stk. 5-12
    .stkRepeal 6176 [12]  -- nr.7 § 193
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (5664, 1), (5664, 2), (5664, 3), (5664, 4), (6176, 1), (6176, 2), (6176, 3), (6176, 4),
    (6176, 5), (6176, 6), (6176, 7), (6176, 8), (6176, 9), (6176, 10), (6176, 11)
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

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 7 -> stk. 5 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk7 :
    finalState.mapPre (6176, 7) = .shifted (6176, 5) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 8 -> stk. 6 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk8 :
    finalState.mapPre (6176, 8) = .shifted (6176, 6) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 9 -> stk. 7 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk9 :
    finalState.mapPre (6176, 9) = .shifted (6176, 7) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 10 -> stk. 8 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk10 :
    finalState.mapPre (6176, 10) = .shifted (6176, 8) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 11 -> stk. 9 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk11 :
    finalState.mapPre (6176, 11) = .shifted (6176, 9) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 12 -> stk. 10 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk12 :
    finalState.mapPre (6176, 12) = .shifted (6176, 10) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 193, stk. 13 -> stk. 11 (Stk. 7-14 bliver herefter stk. 5-12) -/
theorem shift_nr6_p193_stk13 :
    finalState.mapPre (6176, 13) = .shifted (6176, 11) (-2) := by
  decide

/-- Chained shift + repeal: § 193, pre stk. 14 -> repealed (nr.7) -/
theorem shift_nr6_p193_stk14_repealed :
    finalState.mapPre (6176, 14) = .repealed := by
  decide

end StkRewrite.Bills.L00106_Sec3
