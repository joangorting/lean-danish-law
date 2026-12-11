/-
  StkRewrite/Bills/L00089_Sec2.lean
  Auto-generated from 202612L00089.xml (L 89 § 2 -> A20260064129 LBK nr 641 af 01/07/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00089_Sec2

open StkRewrite

def baseAddrs : List Addr :=
  [
    (128, 1), (128, 2), (128, 3), (128, 4)
  ]

def ops : List RewriteOp :=
  [
    .stkRepeal 128 [4],  -- nr.1 § 4
    .paraInsert [(129, 1), (129, 2), (129, 3)],  -- nr.2
    .paraInsert [(4545, 1), (4545, 2)]  -- nr.3
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  [
    (128, 1), (128, 2), (128, 3)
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

end StkRewrite.Bills.L00089_Sec2
