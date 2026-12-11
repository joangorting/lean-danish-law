/-
  StkRewrite/Bills/L00089_Sec7.lean
  Auto-generated from 202612L00089.xml (L 89 § 7 -> A20250125429 LBK nr 1254 af 28/10/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00089_Sec7

open StkRewrite

def baseAddrs : List Addr :=
  [
    (96, 1), (96, 2), (96, 3), (2976, 1), (2976, 2), (2976, 3), (2976, 4), (2976, 5)
  ]

def ops : List RewriteOp :=
  [
    .stkInsert 96 [4],  -- nr.2 § 3
    .paraInsert [(2849, 1)],  -- nr.5
    .stkShiftRange 2976 3 5 4 6,  -- nr.6 § 93: Stk. 3 til 5 bliver herefter stk. 4 til 6
    .stkInsert 2976 [3],  -- nr.6 § 93
    .paraInsert [(3073, 1)]  -- nr.8
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (96, 1), (96, 2), (96, 3), (2976, 1), (2976, 2), (2976, 4), (2976, 5), (2976, 6)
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

/-- STK_SHIFT_RANGE_TIL: § 93, stk. 3 -> stk. 4 (Stk. 3 til 5 bliver herefter stk. 4 til 6) -/
theorem shift_nr6_p93_stk3 :
    finalState.mapPre (2976, 3) = .shifted (2976, 4) 1 := by
  decide

/-- STK_SHIFT_RANGE_TIL: § 93, stk. 4 -> stk. 5 (Stk. 3 til 5 bliver herefter stk. 4 til 6) -/
theorem shift_nr6_p93_stk4 :
    finalState.mapPre (2976, 4) = .shifted (2976, 5) 1 := by
  decide

/-- STK_SHIFT_RANGE_TIL: § 93, stk. 5 -> stk. 6 (Stk. 3 til 5 bliver herefter stk. 4 til 6) -/
theorem shift_nr6_p93_stk5 :
    finalState.mapPre (2976, 5) = .shifted (2976, 6) 1 := by
  decide

end StkRewrite.Bills.L00089_Sec7
