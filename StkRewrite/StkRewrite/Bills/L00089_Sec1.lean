/-
  StkRewrite/Bills/L00089_Sec1.lean
  Auto-generated from 202612L00089.xml (L 89 § 1 -> A20260024229 LBK nr 242 af 30/01/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00089_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  [
    (160, 1), (160, 2), (160, 3), (160, 4), (160, 5), (160, 6), (160, 7), (160, 8),
    (160, 9), (160, 10), (160, 11), (160, 12), (385, 1), (385, 2), (385, 3), (449, 1)
  ]

def ops : List RewriteOp :=
  [
    .stkRepeal 160 [6],  -- nr.6 § 5
    .stkShiftRange 160 7 11 6 10,  -- nr.6 § 5: Stk. 7-11 bliver herefter stk. 6-10
    .stkInsert 160 [11],  -- nr.9 § 5
    .paraInsert [(163, 1), (163, 2), (163, 3), (163, 4)],  -- nr.14
    .stkInsert 385 [4, 5],  -- nr.24 § 12 a
    .paraRepealAndInsert [449] [(449, 1), (449, 2), (449, 3), (449, 4), (449, 5)],  -- nr.30
    .paraInsert [(450, 1), (450, 2)]  -- nr.31
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (160, 1), (160, 2), (160, 3), (160, 4), (160, 5), (160, 6), (160, 7), (160, 8),
    (160, 9), (160, 10), (160, 12), (385, 1), (385, 2), (385, 3)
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

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 7 -> stk. 6 (Stk. 7-11 bliver herefter stk. 6-10) -/
theorem shift_nr6_p5_stk7 :
    finalState.mapPre (160, 7) = .shifted (160, 6) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 8 -> stk. 7 (Stk. 7-11 bliver herefter stk. 6-10) -/
theorem shift_nr6_p5_stk8 :
    finalState.mapPre (160, 8) = .shifted (160, 7) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 9 -> stk. 8 (Stk. 7-11 bliver herefter stk. 6-10) -/
theorem shift_nr6_p5_stk9 :
    finalState.mapPre (160, 9) = .shifted (160, 8) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 10 -> stk. 9 (Stk. 7-11 bliver herefter stk. 6-10) -/
theorem shift_nr6_p5_stk10 :
    finalState.mapPre (160, 10) = .shifted (160, 9) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 5, stk. 11 -> stk. 10 (Stk. 7-11 bliver herefter stk. 6-10) -/
theorem shift_nr6_p5_stk11 :
    finalState.mapPre (160, 11) = .shifted (160, 10) (-1) := by
  decide

/-- Repeal-and-insert nr.30: § 14 a, stk. 1 exists in post-bill state -/
theorem replace_insert_nr30_p14_a_exists :
    postExists finalState (449, 1) = true := by
  decide

end StkRewrite.Bills.L00089_Sec1
