/-
  StkRewrite/Bills/L00103_Sec1.lean
  Auto-generated from 202612L00103.xml (L 103 § 1 -> A20250100129 LBK nr 1001 af 26/06/2025)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00103_Sec1

open StkRewrite

def baseAddrs : List Addr :=
  []

def ops : List RewriteOp :=
  [
    .paraInsert [(257, 1)]  -- nr.1
  ]

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  []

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

end StkRewrite.Bills.L00103_Sec1
