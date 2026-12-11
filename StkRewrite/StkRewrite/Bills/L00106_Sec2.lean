/-
  StkRewrite/Bills/L00106_Sec2.lean
  Auto-generated from 202612L00106.xml (L 106 § 2 -> A20260043229 LBK nr 432 af 16/04/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00106_Sec2

open StkRewrite

def baseAddrs : List Addr :=
  [
    (32, 1), (32, 2), (32, 3), (32, 4), (32, 5), (32, 6), (32, 7), (32, 8),
    (32, 9), (32, 10), (32, 11), (32, 12), (32, 13), (32, 14), (32, 15), (32, 16),
    (32, 17), (32, 18), (32, 19), (1218, 1), (1218, 2), (3241, 1), (3241, 2), (3241, 3),
    (3241, 4), (3969, 1), (3969, 2), (3969, 3), (3969, 4), (6368, 1), (6368, 2), (6368, 3),
    (6368, 4), (6368, 5), (6368, 6), (6368, 7), (6368, 8), (6368, 9), (6368, 10), (6368, 11),
    (6368, 12), (6368, 13), (11328, 1), (11328, 2), (11328, 3), (11328, 4), (11328, 5), (11328, 6),
    (11328, 7), (11328, 8), (11328, 9), (11328, 10), (11328, 11), (11328, 12), (11328, 13), (11328, 14),
    (11328, 15), (11328, 16), (12064, 1), (12256, 1), (12512, 1), (12576, 1), (12832, 1), (12832, 2),
    (12929, 1), (12960, 1), (12992, 1), (12992, 2), (12992, 3), (13120, 1), (13120, 2), (13184, 1),
    (13216, 1), (13344, 1), (14016, 1), (14016, 2), (14016, 3), (14016, 4), (14016, 5), (14016, 6),
    (14016, 7)
  ]

def ops : List RewriteOp :=
  [
    .stkRepeal 32 [7],  -- nr.2 § 1
    .stkShiftRange 32 8 19 7 18,  -- nr.2 § 1: Stk. 8-19 bliver herefter stk. 7-18
    .paraRepealAndInsert [64] [(64, 1), (64, 2), (64, 3), (64, 4), (64, 5), (64, 6)],  -- nr.4
    .paraInsert [(993, 1), (993, 2)],  -- nr.5
    .paraRepealAndInsert [1218] [(1218, 1), (1218, 2), (1218, 3)],  -- nr.6
    .paraInsert [(1985, 1), (1985, 2), (1985, 3)],  -- nr.7
    .paraInsert [(2243, 1), (2243, 2), (2243, 3)],  -- nr.8
    .stkInsert 3241 [5],  -- nr.10 § 101 i
    .stkShiftRange 3969 2 4 3 5,  -- nr.12 § 124 a: Stk. 2-4 bliver herefter stk. 3-5
    .stkInsert 3969 [2],  -- nr.12 § 124 a
    .stkRepeal 6368 [4, 5],  -- nr.17 § 199
    .stkShiftRange 6368 6 13 4 11,  -- nr.17 § 199: Stk. 6-13 bliver herefter stk. 4-11
    .stkRepeal 6368 [11],  -- nr.18 § 199
    .paraInsert [(10592, 1)],  -- nr.21
    .stkShiftSingle 11328 16 17,  -- nr.23 § 354: Stk. 16 bliver herefter stk. 17
    .stkInsert 11328 [16],  -- nr.23 § 354
    .paraRepeal [12064, 12256, 12512, 12576, 12832, 12929, 12960, 12992, 13120, 13184, 13216, 13344],  -- nr.29 repeal §§ 377, 383, 391, 393, 401, 404 a, 405, 406, 410, 412, 413, 417
    .stkInsert 14016 [9, 10]  -- nr.30 § 438
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (32, 1), (32, 2), (32, 3), (32, 4), (32, 5), (32, 6), (32, 7), (32, 8),
    (32, 9), (32, 10), (32, 11), (32, 12), (32, 13), (32, 14), (32, 15), (32, 16),
    (32, 17), (32, 18), (3241, 1), (3241, 2), (3241, 3), (3241, 4), (3969, 1), (3969, 3),
    (3969, 4), (3969, 5), (6368, 1), (6368, 2), (6368, 3), (6368, 4), (6368, 5), (6368, 6),
    (6368, 7), (6368, 8), (6368, 9), (6368, 10), (11328, 1), (11328, 2), (11328, 3), (11328, 4),
    (11328, 5), (11328, 6), (11328, 7), (11328, 8), (11328, 9), (11328, 10), (11328, 11), (11328, 12),
    (11328, 13), (11328, 14), (11328, 15), (11328, 17), (14016, 1), (14016, 2), (14016, 3), (14016, 4),
    (14016, 5), (14016, 6), (14016, 7)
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

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 8 -> stk. 7 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk8 :
    finalState.mapPre (32, 8) = .shifted (32, 7) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 9 -> stk. 8 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk9 :
    finalState.mapPre (32, 9) = .shifted (32, 8) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 10 -> stk. 9 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk10 :
    finalState.mapPre (32, 10) = .shifted (32, 9) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 11 -> stk. 10 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk11 :
    finalState.mapPre (32, 11) = .shifted (32, 10) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 12 -> stk. 11 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk12 :
    finalState.mapPre (32, 12) = .shifted (32, 11) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 13 -> stk. 12 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk13 :
    finalState.mapPre (32, 13) = .shifted (32, 12) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 14 -> stk. 13 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk14 :
    finalState.mapPre (32, 14) = .shifted (32, 13) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 15 -> stk. 14 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk15 :
    finalState.mapPre (32, 15) = .shifted (32, 14) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 16 -> stk. 15 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk16 :
    finalState.mapPre (32, 16) = .shifted (32, 15) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 17 -> stk. 16 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk17 :
    finalState.mapPre (32, 17) = .shifted (32, 16) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 18 -> stk. 17 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk18 :
    finalState.mapPre (32, 18) = .shifted (32, 17) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 1, stk. 19 -> stk. 18 (Stk. 8-19 bliver herefter stk. 7-18) -/
theorem shift_nr2_p1_stk19 :
    finalState.mapPre (32, 19) = .shifted (32, 18) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 124 a, stk. 2 -> stk. 3 (Stk. 2-4 bliver herefter stk. 3-5) -/
theorem shift_nr12_p124_a_stk2 :
    finalState.mapPre (3969, 2) = .shifted (3969, 3) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 124 a, stk. 3 -> stk. 4 (Stk. 2-4 bliver herefter stk. 3-5) -/
theorem shift_nr12_p124_a_stk3 :
    finalState.mapPre (3969, 3) = .shifted (3969, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 124 a, stk. 4 -> stk. 5 (Stk. 2-4 bliver herefter stk. 3-5) -/
theorem shift_nr12_p124_a_stk4 :
    finalState.mapPre (3969, 4) = .shifted (3969, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 6 -> stk. 4 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk6 :
    finalState.mapPre (6368, 6) = .shifted (6368, 4) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 7 -> stk. 5 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk7 :
    finalState.mapPre (6368, 7) = .shifted (6368, 5) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 8 -> stk. 6 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk8 :
    finalState.mapPre (6368, 8) = .shifted (6368, 6) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 9 -> stk. 7 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk9 :
    finalState.mapPre (6368, 9) = .shifted (6368, 7) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 10 -> stk. 8 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk10 :
    finalState.mapPre (6368, 10) = .shifted (6368, 8) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 11 -> stk. 9 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk11 :
    finalState.mapPre (6368, 11) = .shifted (6368, 9) (-2) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 199, stk. 12 -> stk. 10 (Stk. 6-13 bliver herefter stk. 4-11) -/
theorem shift_nr17_p199_stk12 :
    finalState.mapPre (6368, 12) = .shifted (6368, 10) (-2) := by
  decide

/-- Chained shift + repeal: § 199, pre stk. 13 -> repealed (nr.18) -/
theorem shift_nr17_p199_stk13_repealed :
    finalState.mapPre (6368, 13) = .repealed := by
  decide

/-- STK_SHIFT_SINGLE: § 354, stk. 16 -> stk. 17 (Stk. 16 bliver herefter stk. 17) -/
theorem shift_nr23_p354_stk16 :
    finalState.mapPre (11328, 16) = .shifted (11328, 17) 1 := by
  decide

/-- Repeal-and-insert nr.4: § 2, stk. 1 exists in post-bill state -/
theorem replace_insert_nr4_p2_exists :
    postExists finalState (64, 1) = true := by
  decide

/-- Repeal-and-insert nr.6: § 38 b, stk. 1 exists in post-bill state -/
theorem replace_insert_nr6_p38_b_exists :
    postExists finalState (1218, 1) = true := by
  decide

end StkRewrite.Bills.L00106_Sec2
