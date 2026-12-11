/-
  StkRewrite/Bills/L00082_Sec1.lean
  Auto-generated from 202612L00082.xml (L 82 § 1 -> A20240020929 LBK nr 209 af 27/02/2024)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00082_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  [
    (416, 1), (416, 2), (416, 3), (677, 1), (677, 2), (2117, 1), (2117, 2), (2117, 3),
    (2117, 4), (2117, 5), (2126, 1), (2126, 2), (2126, 3), (2126, 4), (2126, 5), (2126, 6)
  ]

def ops : List RewriteOp :=
  [
    .stkShiftPair 416 2 3 3 4,  -- nr.4 § 13: Stk. 2 og 3 bliver herefter stk. 3 og 4
    .stkInsert 416 [2],  -- nr.4 § 13
    .stkInsert 677 [3],  -- nr.7 § 21 e
    .paraInsert [(738, 1)],  -- nr.8
    .stkShiftRange 2117 2 5 3 6,  -- nr.11 § 66 e: Stk. 2-5 bliver herefter stk. 3-6
    .stkInsert 2117 [2],  -- nr.11 § 66 e
    .stkShiftRange 2126 2 6 3 7,  -- nr.12 § 66 n: Stk. 2-6 bliver herefter stk. 3-7
    .stkInsert 2126 [2]  -- nr.12 § 66 n
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (416, 1), (416, 3), (416, 4), (677, 1), (677, 2), (2117, 1), (2117, 3), (2117, 4),
    (2117, 5), (2117, 6), (2126, 1), (2126, 3), (2126, 4), (2126, 5), (2126, 6), (2126, 7)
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

/-- STK_SHIFT_PAIR_OG: § 13, stk. 2 -> stk. 3 (Stk. 2 og 3 bliver herefter stk. 3 og 4) -/
theorem shift_nr4_p13_stk2 :
    finalState.mapPre (416, 2) = .shifted (416, 3) 1 := by
  decide

/-- STK_SHIFT_PAIR_OG: § 13, stk. 3 -> stk. 4 (Stk. 2 og 3 bliver herefter stk. 3 og 4) -/
theorem shift_nr4_p13_stk3 :
    finalState.mapPre (416, 3) = .shifted (416, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 e, stk. 2 -> stk. 3 (Stk. 2-5 bliver herefter stk. 3-6) -/
theorem shift_nr11_p66_e_stk2 :
    finalState.mapPre (2117, 2) = .shifted (2117, 3) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 e, stk. 3 -> stk. 4 (Stk. 2-5 bliver herefter stk. 3-6) -/
theorem shift_nr11_p66_e_stk3 :
    finalState.mapPre (2117, 3) = .shifted (2117, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 e, stk. 4 -> stk. 5 (Stk. 2-5 bliver herefter stk. 3-6) -/
theorem shift_nr11_p66_e_stk4 :
    finalState.mapPre (2117, 4) = .shifted (2117, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 e, stk. 5 -> stk. 6 (Stk. 2-5 bliver herefter stk. 3-6) -/
theorem shift_nr11_p66_e_stk5 :
    finalState.mapPre (2117, 5) = .shifted (2117, 6) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 n, stk. 2 -> stk. 3 (Stk. 2-6 bliver herefter stk. 3-7) -/
theorem shift_nr12_p66_n_stk2 :
    finalState.mapPre (2126, 2) = .shifted (2126, 3) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 n, stk. 3 -> stk. 4 (Stk. 2-6 bliver herefter stk. 3-7) -/
theorem shift_nr12_p66_n_stk3 :
    finalState.mapPre (2126, 3) = .shifted (2126, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 n, stk. 4 -> stk. 5 (Stk. 2-6 bliver herefter stk. 3-7) -/
theorem shift_nr12_p66_n_stk4 :
    finalState.mapPre (2126, 4) = .shifted (2126, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 n, stk. 5 -> stk. 6 (Stk. 2-6 bliver herefter stk. 3-7) -/
theorem shift_nr12_p66_n_stk5 :
    finalState.mapPre (2126, 5) = .shifted (2126, 6) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 66 n, stk. 6 -> stk. 7 (Stk. 2-6 bliver herefter stk. 3-7) -/
theorem shift_nr12_p66_n_stk6 :
    finalState.mapPre (2126, 6) = .shifted (2126, 7) 1 := by
  decide

end StkRewrite.Bills.L00082_Sec1
