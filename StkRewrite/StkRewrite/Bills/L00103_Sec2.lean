/-
  StkRewrite/Bills/L00103_Sec2.lean
  Auto-generated from 202612L00103.xml (L 103 § 2 -> A20220022129 LBK nr 221 af 11/02/2022)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00103_Sec2

open StkRewrite

def baseAddrs : List Addr :=
  [
    (929, 1), (929, 2), (929, 3), (929, 4), (929, 5), (929, 6)
  ]

def ops : List RewriteOp :=
  [
    .paraInsert [(161, 1), (161, 2)],  -- nr.2
    .stkShiftPair 929 5 6 6 7,  -- nr.7 § 29 a: Stk. 5 og 6 bliver herefter stk. 6 og 7
    .stkInsert 929 [5]  -- nr.7 § 29 a
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (929, 1), (929, 2), (929, 3), (929, 4), (929, 6), (929, 7)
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

/-- STK_SHIFT_PAIR_OG: § 29 a, stk. 5 -> stk. 6 (Stk. 5 og 6 bliver herefter stk. 6 og 7) -/
theorem shift_nr7_p29_a_stk5 :
    finalState.mapPre (929, 5) = .shifted (929, 6) 1 := by
  decide

/-- STK_SHIFT_PAIR_OG: § 29 a, stk. 6 -> stk. 7 (Stk. 5 og 6 bliver herefter stk. 6 og 7) -/
theorem shift_nr7_p29_a_stk6 :
    finalState.mapPre (929, 6) = .shifted (929, 7) 1 := by
  decide

end StkRewrite.Bills.L00103_Sec2
