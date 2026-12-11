/-
  StkRewrite/Bills/L00103_Sec4.lean
  Auto-generated from 202612L00103.xml (L 103 § 4 -> A20110045730 LOV nr 457 af 18/05/2011)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00103_Sec4

open StkRewrite

def baseAddrs : List Addr :=
  [
    (64, 1), (64, 2), (96, 1), (96, 2), (96, 3), (96, 4), (160, 1), (160, 2),
    (160, 3), (160, 4), (160, 5), (160, 6)
  ]

def ops : List RewriteOp :=
  [
    .stkInsert 64 [3],  -- nr.3 § 2
    .stkRepeal 96 [2],  -- nr.4 § 3
    .stkShiftPair 96 3 4 2 3,  -- nr.4 § 3: Stk. 3 og 4 bliver herefter stk. 2 og 3
    .paraInsert [(97, 1)],  -- nr.5
    .stkShiftRange 160 3 6 4 7,  -- nr.10 § 5: Stk. 3-6 bliver herefter stk. 4-7
    .stkInsert 160 [3]  -- nr.10 § 5
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (64, 1), (64, 2), (96, 1), (96, 2), (96, 3), (160, 1), (160, 2), (160, 4),
    (160, 5), (160, 6), (160, 7)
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

/-- STK_SHIFT_PAIR_OG: § 3, stk. 3 -> stk. 2 (Stk. 3 og 4 bliver herefter stk. 2 og 3) -/
theorem shift_nr4_p3_stk3 :
    finalState.mapPre (96, 3) = .shifted (96, 2) (-1) := by
  decide

/-- STK_SHIFT_PAIR_OG: § 3, stk. 4 -> stk. 3 (Stk. 3 og 4 bliver herefter stk. 2 og 3) -/
theorem shift_nr4_p3_stk4 :
    finalState.mapPre (96, 4) = .shifted (96, 3) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 3 -> stk. 4 (Stk. 3-6 bliver herefter stk. 4-7) -/
theorem shift_nr10_p5_stk3 :
    finalState.mapPre (160, 3) = .shifted (160, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 4 -> stk. 5 (Stk. 3-6 bliver herefter stk. 4-7) -/
theorem shift_nr10_p5_stk4 :
    finalState.mapPre (160, 4) = .shifted (160, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 5 -> stk. 6 (Stk. 3-6 bliver herefter stk. 4-7) -/
theorem shift_nr10_p5_stk5 :
    finalState.mapPre (160, 5) = .shifted (160, 6) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 6 -> stk. 7 (Stk. 3-6 bliver herefter stk. 4-7) -/
theorem shift_nr10_p5_stk6 :
    finalState.mapPre (160, 6) = .shifted (160, 7) 1 := by
  decide

end StkRewrite.Bills.L00103_Sec4
