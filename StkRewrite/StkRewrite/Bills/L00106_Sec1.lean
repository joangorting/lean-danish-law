/-
  StkRewrite/Bills/L00106_Sec1.lean
  Auto-generated from 202612L00106.xml (L 106 § 1 -> A20260046729 LBK nr 467 af 26/04/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00106_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  [
    (32, 1), (32, 2), (32, 3), (416, 1), (416, 2), (416, 3), (416, 4), (416, 5),
    (416, 6), (544, 1), (544, 2), (544, 3), (832, 1), (832, 2), (832, 3), (832, 4),
    (832, 5), (2208, 1), (2208, 2), (2208, 3), (2304, 1), (2304, 2), (2304, 3), (2304, 4),
    (2656, 1), (2656, 2), (2656, 3), (2688, 1), (2720, 1), (2720, 2), (2752, 1), (2848, 1),
    (2848, 2), (2880, 1), (2880, 2), (2912, 1), (2912, 2), (2912, 3), (2944, 1), (2976, 1),
    (4000, 1), (4000, 2), (4000, 3), (4000, 4), (4032, 1), (4032, 2), (4032, 3), (4832, 1),
    (4832, 2), (4832, 3), (4832, 4), (4864, 1), (4864, 2), (5120, 1), (5120, 2), (5120, 3),
    (5120, 4), (5120, 5), (5120, 6), (5120, 7), (5120, 8), (5120, 9), (5120, 10), (9376, 1),
    (9376, 2), (9376, 3), (9440, 1), (9440, 2)
  ]

def ops : List RewriteOp :=
  [
    .stkInsert 32 [4],  -- nr.3 § 1
    .paraInsert [(129, 1)],  -- nr.6
    .stkShiftPair 416 5 6 7 8,  -- nr.11 § 13: Stk. 5 og 6 bliver herefter stk. 7 og 8
    .stkInsert 416 [5, 6],  -- nr.11 § 13
    .stkRepeal 544 [3],  -- nr.12 § 17
    .stkRepeal 832 [4],  -- nr.14 § 26
    .stkShiftSingle 832 5 4,  -- nr.14 § 26: Stk. 5 bliver herefter stk. 4
    .paraInsert [(1409, 1), (1409, 2), (1409, 3), (1410, 1), (1411, 1), (1411, 2), (1411, 3), (1411, 4), (1411, 5), (1411, 6), (1411, 7), (1412, 1), (1413, 1), (1413, 2), (1414, 1), (1415, 1), (1415, 2), (1416, 1), (1417, 1), (1417, 2), (1418, 1), (1419, 1), (1419, 2), (1420, 1), (1420, 2), (1421, 1), (1421, 2), (1421, 3), (1421, 4), (1422, 1), (1423, 1), (1423, 2), (1423, 3), (1424, 1), (1424, 2), (1425, 1), (1425, 2), (1426, 1), (1427, 1), (1428, 1), (1428, 2), (1429, 1), (1429, 2), (1429, 3), (1430, 1), (1430, 2), (1431, 1), (1432, 1), (1433, 1), (1433, 2), (1434, 1), (1434, 2), (1435, 1), (1436, 1), (1437, 1)],  -- nr.15
    .paraRepealAndInsert [2208] [(2208, 1), (2208, 2), (2208, 3)],  -- nr.24
    .stkRepeal 2304 [1, 2],  -- nr.27 § 72
    .stkShiftPair 2304 3 4 1 2,  -- nr.27 § 72: Stk. 3 og 4 bliver herefter stk. 1 og 2
    .paraRepeal [2656, 2688, 2720, 2752],  -- nr.34 repeal §§ 83, 84, 85, 86
    .paraRepeal [2848, 2880, 2912, 2944, 2976],  -- nr.44 repeal §§ 89, 90, 91, 92, 93
    .paraRepeal [4000, 4032],  -- nr.49 repeal §§ 125, 126
    .paraRepeal [4832, 4864],  -- nr.58 repeal §§ 151, 152
    .stkRepeal 5120 [8, 9],  -- nr.60 § 160
    .stkShiftSingle 5120 10 8,  -- nr.60 § 160: Stk. 10 bliver herefter stk. 8
    .paraInsert [(8545, 1), (8545, 2), (8545, 3), (8545, 4), (8545, 5), (8545, 6), (8545, 7), (8545, 8)],  -- nr.78
    .paraInsert [(9185, 1), (9185, 2), (9186, 1), (9187, 1), (9187, 2), (9188, 1), (9188, 2), (9189, 1), (9189, 2), (9189, 3), (9189, 4), (9190, 1), (9190, 2), (9191, 1), (9191, 2), (9191, 3), (9191, 4), (9191, 5), (9191, 6), (9191, 7), (9192, 1), (9192, 2), (9193, 1)],  -- nr.81
    .paraRepeal [9376, 9440]  -- nr.83 repeal §§ 293, 295
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (32, 1), (32, 2), (32, 3), (416, 1), (416, 2), (416, 3), (416, 4), (416, 7),
    (416, 8), (544, 1), (544, 2), (832, 1), (832, 2), (832, 3), (832, 4), (2304, 1),
    (2304, 2), (5120, 1), (5120, 2), (5120, 3), (5120, 4), (5120, 5), (5120, 6), (5120, 7),
    (5120, 8)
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

/-- STK_SHIFT_PAIR_OG: § 13, stk. 5 -> stk. 7 (Stk. 5 og 6 bliver herefter stk. 7 og 8) -/
theorem shift_nr11_p13_stk5 :
    finalState.mapPre (416, 5) = .shifted (416, 7) 2 := by
  decide

/-- STK_SHIFT_PAIR_OG: § 13, stk. 6 -> stk. 8 (Stk. 5 og 6 bliver herefter stk. 7 og 8) -/
theorem shift_nr11_p13_stk6 :
    finalState.mapPre (416, 6) = .shifted (416, 8) 2 := by
  decide

/-- STK_SHIFT_SINGLE: § 26, stk. 5 -> stk. 4 (Stk. 5 bliver herefter stk. 4) -/
theorem shift_nr14_p26_stk5 :
    finalState.mapPre (832, 5) = .shifted (832, 4) (-1) := by
  decide

/-- STK_SHIFT_PAIR_OG: § 72, stk. 3 -> stk. 1 (Stk. 3 og 4 bliver herefter stk. 1 og 2) -/
theorem shift_nr27_p72_stk3 :
    finalState.mapPre (2304, 3) = .shifted (2304, 1) (-2) := by
  decide

/-- STK_SHIFT_PAIR_OG: § 72, stk. 4 -> stk. 2 (Stk. 3 og 4 bliver herefter stk. 1 og 2) -/
theorem shift_nr27_p72_stk4 :
    finalState.mapPre (2304, 4) = .shifted (2304, 2) (-2) := by
  decide

/-- STK_SHIFT_SINGLE: § 160, stk. 10 -> stk. 8 (Stk. 10 bliver herefter stk. 8) -/
theorem shift_nr60_p160_stk10 :
    finalState.mapPre (5120, 10) = .shifted (5120, 8) (-2) := by
  decide

/-- Repeal-and-insert nr.24: § 69, stk. 1 exists in post-bill state -/
theorem replace_insert_nr24_p69_exists :
    postExists finalState (2208, 1) = true := by
  decide

end StkRewrite.Bills.L00106_Sec1
