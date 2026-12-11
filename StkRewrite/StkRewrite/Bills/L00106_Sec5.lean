/-
  StkRewrite/Bills/L00106_Sec5.lean
  Auto-generated from 202612L00106.xml (L 106 § 5 -> A20260046429 LBK nr 464 af 01/05/2026)
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.
-/
import StkRewrite.Core

namespace StkRewrite.Bills.L00106_Sec5

open StkRewrite

def baseAddrs : List Addr :=
  []

def ops : List RewriteOp :=
  [
    .paraInsert [(4000, 1), (4000, 2)],  -- nr.2
    .paraInsert [(6849, 1), (6849, 2), (6849, 3)]  -- nr.4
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

end StkRewrite.Bills.L00106_Sec5
