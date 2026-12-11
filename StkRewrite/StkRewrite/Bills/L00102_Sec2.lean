/-
  StkRewrite/Bills/L00102_Sec2.lean
  Auto-generated from 202612L00102.xml (L 102 § 2 -> A20250129429 LBK nr 1294 af 07/11/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00102_Sec2

open StkRewrite

def baseAddrs : List Addr :=
  [
    (1600, 1), (1600, 2), (1600, 3), (1920, 1), (1920, 2), (2112, 1), (2112, 2), (2112, 3),
    (2112, 4)
  ]

def ops : List RewriteOp :=
  [
    .stkShiftSingle 1600 3 4,  -- nr.1 § 50: Stk. 3 bliver herefter stk. 4
    .stkInsert 1600 [3],  -- nr.1 § 50
    .stkInsert 1920 [3],  -- nr.2 § 60
    .stkInsert 2112 [5]  -- nr.3 § 66
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (1600, 1), (1600, 2), (1600, 4), (1920, 1), (1920, 2), (2112, 1), (2112, 2), (2112, 3),
    (2112, 4)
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

/-- STK_SHIFT_SINGLE: § 50, stk. 3 -> stk. 4 (Stk. 3 bliver herefter stk. 4) -/
theorem shift_nr1_p50_stk3 :
    finalState.mapPre (1600, 3) = .shifted (1600, 4) 1 := by
  decide

end StkRewrite.Bills.L00102_Sec2
