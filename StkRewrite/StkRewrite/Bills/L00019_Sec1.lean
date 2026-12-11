/-
  StkRewrite/Bills/L00019_Sec1.lean
  Auto-generated from 202612L00019.xml (L 19 § 1 -> A20260011829 LBK nr 118 af 12/01/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00019_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  [
    (2752, 1), (2752, 2), (4000, 1), (4000, 2), (4000, 3), (4000, 4), (4000, 5), (4000, 6)
  ]

def ops : List RewriteOp :=
  [
    .stkShiftSingle 2752 2 3,  -- nr.2 § 86: Stk. 2 bliver herefter stk. 3
    .stkInsert 2752 [2],  -- nr.2 § 86
    .stkShiftSingle 4000 6 7,  -- nr.5 § 125: Stk. 6 bliver herefter stk. 7
    .stkInsert 4000 [6]  -- nr.5 § 125
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (2752, 1), (2752, 3), (4000, 1), (4000, 2), (4000, 3), (4000, 4), (4000, 5), (4000, 7)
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

/-- STK_SHIFT_SINGLE: § 86, stk. 2 -> stk. 3 (Stk. 2 bliver herefter stk. 3) -/
theorem shift_nr2_p86_stk2 :
    finalState.mapPre (2752, 2) = .shifted (2752, 3) 1 := by
  decide

/-- STK_SHIFT_SINGLE: § 125, stk. 6 -> stk. 7 (Stk. 6 bliver herefter stk. 7) -/
theorem shift_nr5_p125_stk6 :
    finalState.mapPre (4000, 6) = .shifted (4000, 7) 1 := by
  decide

end StkRewrite.Bills.L00019_Sec1
