/-
  StkRewrite/Bills/L00102_Sec1.lean
  Auto-generated from 202612L00102.xml (L 102 § 1 -> A20250129829 LBK nr 1298 af 07/11/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00102_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  [
    (21920, 1), (21920, 2), (25152, 1), (25152, 2), (25152, 3), (25152, 4), (25152, 5), (25152, 6),
    (25728, 1), (25728, 2), (25728, 3), (25728, 4), (25728, 5), (26592, 1), (26592, 2), (26592, 3),
    (26592, 4), (26592, 5), (26592, 6), (26592, 7), (26592, 8), (27136, 1), (27136, 2), (27264, 1),
    (27264, 2), (27264, 3), (27328, 1), (27328, 2), (27328, 3), (27328, 4), (31584, 1), (31584, 2),
    (31584, 3), (31584, 4), (31584, 5), (32582, 1), (32582, 2), (32582, 3), (32582, 4)
  ]

def ops : List RewriteOp :=
  [
    .paraInsert [(5121, 1)],  -- nr.2
    .paraInsert [(5569, 1), (5569, 2)],  -- nr.3
    .stkInsert 21920 [3, 4],  -- nr.5 § 685
    .paraInsert [(23939, 1), (23939, 2)],  -- nr.13
    .stkShiftSingle 25152 6 7,  -- nr.15 § 786: Stk. 6 bliver herefter stk. 7
    .stkInsert 25152 [6],  -- nr.15 § 786
    .stkShiftSingle 25728 5 6,  -- nr.17 § 804: Stk. 5 bliver herefter stk. 6
    .stkInsert 25728 [5],  -- nr.17 § 804
    .stkInsert 26592 [9, 10],  -- nr.20 § 831
    .stkShiftSingle 27136 2 4,  -- nr.24 § 848: Stk. 2 bliver herefter stk. 4
    .stkInsert 27136 [2, 3],  -- nr.24 § 848
    .stkShiftPair 27264 2 3 3 4,  -- nr.25 § 852: Stk. 2 og 3 bliver herefter stk. 3 og 4
    .stkInsert 27264 [2],  -- nr.25 § 852
    .stkShiftRange 27328 2 4 3 5,  -- nr.27 § 854: Stk. 2-4 bliver herefter stk. 3-5
    .stkInsert 27328 [2],  -- nr.27 § 854
    .paraInsert [(29763, 1)],  -- nr.35
    .stkInsert 31584 [6],  -- nr.39 § 987
    .stkInsert 32582 [5, 6]  -- nr.40 § 1018 f
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (21920, 1), (21920, 2), (25152, 1), (25152, 2), (25152, 3), (25152, 4), (25152, 5), (25152, 7),
    (25728, 1), (25728, 2), (25728, 3), (25728, 4), (25728, 6), (26592, 1), (26592, 2), (26592, 3),
    (26592, 4), (26592, 5), (26592, 6), (26592, 7), (26592, 8), (27136, 1), (27136, 4), (27264, 1),
    (27264, 3), (27264, 4), (27328, 1), (27328, 3), (27328, 4), (27328, 5), (31584, 1), (31584, 2),
    (31584, 3), (31584, 4), (31584, 5), (32582, 1), (32582, 2), (32582, 3), (32582, 4)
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

/-- STK_SHIFT_SINGLE: § 786, stk. 6 -> stk. 7 (Stk. 6 bliver herefter stk. 7) -/
theorem shift_nr15_p786_stk6 :
    finalState.mapPre (25152, 6) = .shifted (25152, 7) 1 := by
  decide

/-- STK_SHIFT_SINGLE: § 804, stk. 5 -> stk. 6 (Stk. 5 bliver herefter stk. 6) -/
theorem shift_nr17_p804_stk5 :
    finalState.mapPre (25728, 5) = .shifted (25728, 6) 1 := by
  decide

/-- STK_SHIFT_SINGLE: § 848, stk. 2 -> stk. 4 (Stk. 2 bliver herefter stk. 4) -/
theorem shift_nr24_p848_stk2 :
    finalState.mapPre (27136, 2) = .shifted (27136, 4) 2 := by
  decide

/-- STK_SHIFT_PAIR_OG: § 852, stk. 2 -> stk. 3 (Stk. 2 og 3 bliver herefter stk. 3 og 4) -/
theorem shift_nr25_p852_stk2 :
    finalState.mapPre (27264, 2) = .shifted (27264, 3) 1 := by
  decide

/-- STK_SHIFT_PAIR_OG: § 852, stk. 3 -> stk. 4 (Stk. 2 og 3 bliver herefter stk. 3 og 4) -/
theorem shift_nr25_p852_stk3 :
    finalState.mapPre (27264, 3) = .shifted (27264, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 854, stk. 2 -> stk. 3 (Stk. 2-4 bliver herefter stk. 3-5) -/
theorem shift_nr27_p854_stk2 :
    finalState.mapPre (27328, 2) = .shifted (27328, 3) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 854, stk. 3 -> stk. 4 (Stk. 2-4 bliver herefter stk. 3-5) -/
theorem shift_nr27_p854_stk3 :
    finalState.mapPre (27328, 3) = .shifted (27328, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 854, stk. 4 -> stk. 5 (Stk. 2-4 bliver herefter stk. 3-5) -/
theorem shift_nr27_p854_stk4 :
    finalState.mapPre (27328, 4) = .shifted (27328, 5) 1 := by
  decide

end StkRewrite.Bills.L00102_Sec1
