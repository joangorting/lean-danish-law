/-
  StkRewrite/Bills/L00106_Sec4.lean
  Auto-generated from 202612L00106.xml (L 106 § 4 -> A20250153929 LBK nr 1539 af 18/11/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00106_Sec4

open StkRewrite

def baseAddrs : List Addr :=
  [
    (32, 1), (32, 2), (64, 1), (64, 2), (64, 3), (96, 1), (96, 2), (96, 3),
    (96, 4), (96, 5), (96, 6), (96, 7), (96, 8), (128, 1), (128, 2), (128, 3),
    (128, 4), (128, 5), (128, 6), (128, 7), (160, 1), (160, 2), (160, 3), (192, 1),
    (224, 1), (224, 2), (256, 1), (256, 2), (257, 1), (257, 2), (257, 3), (257, 4),
    (257, 5), (257, 6), (257, 7), (288, 1), (320, 1), (352, 1), (352, 2), (352, 3),
    (384, 1), (384, 2), (384, 3), (384, 4), (384, 5), (384, 6), (384, 7), (416, 1),
    (416, 2), (416, 3), (416, 4), (416, 5), (416, 6), (416, 7), (416, 8), (416, 9),
    (448, 1), (448, 2), (448, 3), (448, 4), (448, 5), (448, 6), (448, 7), (480, 1),
    (480, 2), (480, 3), (480, 4), (480, 5), (480, 6), (480, 7), (480, 8), (481, 1),
    (481, 2), (482, 1), (512, 1), (512, 2), (544, 1), (544, 2), (544, 3), (704, 1),
    (704, 2), (704, 3), (704, 4), (704, 5)
  ]

def ops : List RewriteOp :=
  [
    .paraRepealAndInsert [32] [(32, 1), (32, 2)],  -- nr.2
    .paraRepealAndInsert [64] [(64, 1)],  -- nr.5
    .paraRepealAndInsert [96] [(96, 1), (96, 2), (96, 3), (96, 4)],  -- nr.7
    .paraInsert [(97, 1), (97, 2), (97, 3), (97, 4), (97, 5)],  -- nr.8
    .paraRepealAndInsert [128] [(128, 1), (128, 2), (128, 3), (128, 4), (128, 5)],  -- nr.10
    .paraRepeal [160],  -- nr.12 repeal §§ 5
    .paraRepealAndInsert [192] [(192, 1), (192, 2)],  -- nr.20
    .paraRepeal [224],  -- nr.21 repeal §§ 7
    .paraRepeal [256],  -- nr.23 repeal §§ 8
    .stkRepeal 257 [4],  -- nr.27 § 8 a
    .stkShiftRange 257 5 7 4 6,  -- nr.27 § 8 a: Stk. 5-7 bliver herefter stk. 4-6
    .paraInsert [(262, 1), (262, 2)],  -- nr.39
    .paraInsert [(263, 1), (263, 2), (264, 1), (264, 2), (264, 3), (265, 1), (265, 2)],  -- nr.40
    .paraRepealAndInsert [288] [(288, 1), (288, 2), (288, 3), (288, 4), (288, 5)],  -- nr.42
    .paraRepeal [320, 352],  -- nr.43 repeal §§ 10, 11
    .stkRepeal 384 [2, 3, 4, 5],  -- nr.46 § 12
    .stkShiftPair 384 6 7 2 3,  -- nr.46 § 12: Stk. 6 og 7 bliver herefter stk. 2 og 3
    .paraInsert [(385, 1), (385, 2), (385, 3), (386, 1), (386, 2), (387, 1)],  -- nr.48
    .stkShiftRange 416 4 9 5 10,  -- nr.51 § 13: Stk. 4-9 bliver herefter stk. 5-10
    .stkInsert 416 [4],  -- nr.51 § 13
    .paraRepealAndInsert [448] [(448, 1), (448, 2), (448, 3), (448, 4), (448, 5), (448, 6), (448, 7), (448, 8), (448, 9), (448, 10), (448, 11)],  -- nr.58
    .paraRepealAndInsert [480] [(480, 1), (480, 2)],  -- nr.60
    .paraRepealAndInsert [481, 482] [(481, 1), (482, 1), (482, 2), (483, 1), (483, 2), (484, 1), (484, 2), (484, 3), (484, 4), (485, 1), (485, 2), (486, 1), (486, 2), (486, 3), (486, 4), (486, 5), (486, 6), (486, 7), (487, 1), (488, 1), (488, 2)],  -- nr.61
    .paraRepealAndInsert [512] [(512, 1), (512, 2)],  -- nr.63
    .paraRepealAndInsert [544] [(544, 1), (544, 2), (544, 3), (544, 4)],  -- nr.65
    .paraRepealAndInsert [704] [(704, 1), (704, 2), (704, 3), (704, 4), (704, 5), (704, 6), (704, 7), (704, 8)]  -- nr.70
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (257, 1), (257, 2), (257, 3), (257, 4), (257, 5), (257, 6), (384, 1), (384, 2),
    (384, 3), (416, 1), (416, 2), (416, 3), (416, 5), (416, 6), (416, 7), (416, 8),
    (416, 9), (416, 10)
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

/-- STK_SHIFT_RANGE_DASH: § 8 a, stk. 5 -> stk. 4 (Stk. 5-7 bliver herefter stk. 4-6) -/
theorem shift_nr27_p8_a_stk5 :
    finalState.mapPre (257, 5) = .shifted (257, 4) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 8 a, stk. 6 -> stk. 5 (Stk. 5-7 bliver herefter stk. 4-6) -/
theorem shift_nr27_p8_a_stk6 :
    finalState.mapPre (257, 6) = .shifted (257, 5) (-1) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 8 a, stk. 7 -> stk. 6 (Stk. 5-7 bliver herefter stk. 4-6) -/
theorem shift_nr27_p8_a_stk7 :
    finalState.mapPre (257, 7) = .shifted (257, 6) (-1) := by
  decide

/-- STK_SHIFT_PAIR_OG: § 12, stk. 6 -> stk. 2 (Stk. 6 og 7 bliver herefter stk. 2 og 3) -/
theorem shift_nr46_p12_stk6 :
    finalState.mapPre (384, 6) = .shifted (384, 2) (-4) := by
  decide

/-- STK_SHIFT_PAIR_OG: § 12, stk. 7 -> stk. 3 (Stk. 6 og 7 bliver herefter stk. 2 og 3) -/
theorem shift_nr46_p12_stk7 :
    finalState.mapPre (384, 7) = .shifted (384, 3) (-4) := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 13, stk. 4 -> stk. 5 (Stk. 4-9 bliver herefter stk. 5-10) -/
theorem shift_nr51_p13_stk4 :
    finalState.mapPre (416, 4) = .shifted (416, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 13, stk. 5 -> stk. 6 (Stk. 4-9 bliver herefter stk. 5-10) -/
theorem shift_nr51_p13_stk5 :
    finalState.mapPre (416, 5) = .shifted (416, 6) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 13, stk. 6 -> stk. 7 (Stk. 4-9 bliver herefter stk. 5-10) -/
theorem shift_nr51_p13_stk6 :
    finalState.mapPre (416, 6) = .shifted (416, 7) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 13, stk. 7 -> stk. 8 (Stk. 4-9 bliver herefter stk. 5-10) -/
theorem shift_nr51_p13_stk7 :
    finalState.mapPre (416, 7) = .shifted (416, 8) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 13, stk. 8 -> stk. 9 (Stk. 4-9 bliver herefter stk. 5-10) -/
theorem shift_nr51_p13_stk8 :
    finalState.mapPre (416, 8) = .shifted (416, 9) 1 := by
  decide

/-- STK_SHIFT_RANGE_DASH: § 13, stk. 9 -> stk. 10 (Stk. 4-9 bliver herefter stk. 5-10) -/
theorem shift_nr51_p13_stk9 :
    finalState.mapPre (416, 9) = .shifted (416, 10) 1 := by
  decide

/-- Repeal-and-insert nr.2: § 1, stk. 1 exists in post-bill state -/
theorem replace_insert_nr2_p1_exists :
    postExists finalState (32, 1) = true := by
  decide

/-- Repeal-and-insert nr.7: § 3, stk. 1 exists in post-bill state -/
theorem replace_insert_nr7_p3_exists :
    postExists finalState (96, 1) = true := by
  decide

/-- Repeal-and-insert nr.10: § 4, stk. 1 exists in post-bill state -/
theorem replace_insert_nr10_p4_exists :
    postExists finalState (128, 1) = true := by
  decide

/-- Repeal-and-insert nr.20: § 6, stk. 1 exists in post-bill state -/
theorem replace_insert_nr20_p6_exists :
    postExists finalState (192, 1) = true := by
  decide

/-- Repeal-and-insert nr.42: § 9, stk. 1 exists in post-bill state -/
theorem replace_insert_nr42_p9_exists :
    postExists finalState (288, 1) = true := by
  decide

/-- Repeal-and-insert nr.58: § 14, stk. 1 exists in post-bill state -/
theorem replace_insert_nr58_p14_exists :
    postExists finalState (448, 1) = true := by
  decide

/-- Repeal-and-insert nr.60: § 15, stk. 1 exists in post-bill state -/
theorem replace_insert_nr60_p15_exists :
    postExists finalState (480, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 a, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_a_exists :
    postExists finalState (481, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 b, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_b_exists :
    postExists finalState (482, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 c, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_c_exists :
    postExists finalState (483, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 d, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_d_exists :
    postExists finalState (484, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 e, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_e_exists :
    postExists finalState (485, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 f, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_f_exists :
    postExists finalState (486, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 g, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_g_exists :
    postExists finalState (487, 1) = true := by
  decide

/-- Repeal-and-insert nr.61: § 15 h, stk. 1 exists in post-bill state -/
theorem replace_insert_nr61_p15_h_exists :
    postExists finalState (488, 1) = true := by
  decide

/-- Repeal-and-insert nr.63: § 16, stk. 1 exists in post-bill state -/
theorem replace_insert_nr63_p16_exists :
    postExists finalState (512, 1) = true := by
  decide

/-- Repeal-and-insert nr.65: § 17, stk. 1 exists in post-bill state -/
theorem replace_insert_nr65_p17_exists :
    postExists finalState (544, 1) = true := by
  decide

/-- Repeal-and-insert nr.70: § 22, stk. 1 exists in post-bill state -/
theorem replace_insert_nr70_p22_exists :
    postExists finalState (704, 1) = true := by
  decide

end StkRewrite.Bills.L00106_Sec4
