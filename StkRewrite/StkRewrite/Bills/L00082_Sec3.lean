/-
  StkRewrite/Bills/L00082_Sec3.lean
  Auto-generated from 202612L00082.xml (L 82 § 3 -> A20240041729 LBK nr 417 af 23/04/2024)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
  PROVENANCE NOTE (post-LBK inference): 1 base address(es) not present in frozen LBK XML snapshot were inferred from post-LBK amending acts: § 7, stk. 7 = (224, 7).
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00082_Sec3

open StkRewrite

def baseAddrs : List Addr :=
  [
    (224, 1), (224, 2), (224, 3), (224, 4), (224, 5), (224, 6), (224, 7), (576, 1),
    (576, 2)
  ]

def ops : List RewriteOp :=
  [
    .stkShiftPair 224 6 7 8 9,  -- nr.2 § 7: Stk. 6 og 7 bliver herefter stk. 8 og 9
    .stkInsert 224 [6, 7],  -- nr.2 § 7
    .stkShiftSingle 576 2 3,  -- nr.11 § 18: Stk. 2 bliver herefter stk. 3
    .stkInsert 576 [2]  -- nr.11 § 18
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (224, 1), (224, 2), (224, 3), (224, 4), (224, 5), (224, 8), (224, 9), (576, 1),
    (576, 3)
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

/-- STK_SHIFT_PAIR_OG: § 7, stk. 6 -> stk. 8 (Stk. 6 og 7 bliver herefter stk. 8 og 9) -/
theorem shift_nr2_p7_stk6 :
    finalState.mapPre (224, 6) = .shifted (224, 8) 2 := by
  decide

/-- STK_SHIFT_PAIR_OG: § 7, stk. 7 -> stk. 9 (Stk. 6 og 7 bliver herefter stk. 8 og 9) -/
theorem shift_nr2_p7_stk7 :
    finalState.mapPre (224, 7) = .shifted (224, 9) 2 := by
  decide

/-- STK_SHIFT_SINGLE: § 18, stk. 2 -> stk. 3 (Stk. 2 bliver herefter stk. 3) -/
theorem shift_nr11_p18_stk2 :
    finalState.mapPre (576, 2) = .shifted (576, 3) 1 := by
  decide

end StkRewrite.Bills.L00082_Sec3
