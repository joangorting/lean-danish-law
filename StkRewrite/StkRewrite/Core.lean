/-
  StkRewrite/Core.lean
  Core Lean 4 (v4.33.1, zero Mathlib, zero sorry, zero native_decide)
  Formal Stk.-Renumbering Rewrite Engine for Danish Legislative Bills (LSF).

  Mirrors `address_map.py` 1:1 on finite address spaces `List (Nat × Nat)`.
-/

namespace StkRewrite

/-- Finite statutory address: `(paraId, stk)` where `paraId = paraNum * 32 + letterIdx`. -/
abbrev Addr := Nat × Nat

/-- Total address mapping status with the four canonical domains. -/
inductive AddrStatus where
  | unchanged (dst : Addr)
  | shifted (dst : Addr) (delta : Int)
  | repealed
  | inserted (dst : Addr)
  deriving DecidableEq, Repr

/-- Extract destination address of a surviving (unchanged or shifted) pre-bill mapping. -/
def destOf : AddrStatus → Option Addr
  | .unchanged d => some d
  | .shifted d _ => some d
  | .repealed    => none
  | .inserted d  => some d

/-- Whether a pre-bill address survives (unchanged or shifted). -/
def isSurviving : AddrStatus → Bool
  | .unchanged _ => true
  | .shifted _ _ => true
  | .repealed    => false
  | .inserted _  => false

/-- Algebraic rewrite operations corresponding to Danish Lex Dania bill constructs. -/
inductive RewriteOp where
  /-- `Stk. oldStart-oldEnd bliver herefter stk. newStart-newEnd` and `Stk. X til Y ...` -/
  | stkShiftRange (p oldStart oldEnd newStart newEnd : Nat)
  /-- `Stk. oldA og oldB bliver herefter stk. newA og newB` -/
  | stkShiftPair (p oldA oldB newA newB : Nat)
  /-- `Stk. X, Y og Z bliver herefter stk. A, B og C` (3+-item explicit list shift) -/
  | stkShiftList (p : Nat) (pairs : List (Nat × Nat))
  /-- `Stk. oldStk bliver herefter stk. newStk` -/
  | stkShiftSingle (p oldStk newStk : Nat)
  /-- Insertion of new stks at post-shift positions in paragraph `p`. -/
  | stkInsert (p : Nat) (newStks : List Nat)
  /-- Repeal of stks at their current positions in paragraph `p`. -/
  | stkRepeal (p : Nat) (stks : List Nat)
  /-- Pure repeal of entire paragraphs `ps`. -/
  | paraRepeal (ps : List Nat)
  /-- Combined `§§ X a og X b ophæves og i stedet indsættes:` (and whole-para replace). -/
  | paraRepealAndInsert (repealedPs : List Nat) (insertedAddrs : List Addr)
  /-- Insertion of newly created paragraphs. -/
  | paraInsert (insertedAddrs : List Addr)
  deriving DecidableEq, Repr

/-- State of the total address map over a finite base address space. -/
structure AddressState where
  baseAddrs : List Addr
  mapPre    : Addr → AddrStatus
  inserted  : List Addr

/-- Initial identity map on a finite pre-bill address space. -/
def initState (base : List Addr) : AddressState :=
  { baseAddrs := base
    mapPre := fun a => AddrStatus.unchanged a
    inserted := [] }

/-- Helper: apply a single-paragraph stk remapping function to an address status. -/
def remapStatus (pre : Addr) (st : AddrStatus) (f : Addr → Option Addr) : AddrStatus :=
  match st with
  | .unchanged cur =>
      match f cur with
      | some nxt =>
          if nxt == pre then .unchanged nxt
          else .shifted nxt ((nxt.2 : Int) - (pre.2 : Int))
      | none => .unchanged cur
  | .shifted cur d =>
      match f cur with
      | some nxt =>
          if nxt == pre then .unchanged nxt
          else .shifted nxt ((nxt.2 : Int) - (pre.2 : Int))
      | none => .shifted cur d
  | .repealed => .repealed
  | .inserted cur =>
      match f cur with
      | some nxt => .inserted nxt
      | none => .inserted cur

/-- Helper: remap inserted addresses under `f`. -/
def remapInserted (ins : List Addr) (f : Addr → Option Addr) : List Addr :=
  ins.map (fun a => match f a with | some nxt => nxt | none => a)

/-- Decidable duplicate-free predicate on lists. -/
def listNodup [BEq α] : List α → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && listNodup xs

/-- Decidable well-formedness predicate for a single `RewriteOp`.
    Enforces positive subsection numbers (`stk ≥ 1`),
    `oldStart ≤ oldEnd ∧ newStart ≤ newEnd ∧ oldEnd - oldStart = newEnd - newStart`
    on range shifts, distinct endpoints on pair shifts, and duplicate-free lists everywhere. -/
def opWellFormed : RewriteOp → Bool
  | .stkShiftRange _ oldStart oldEnd newStart newEnd =>
      decide (1 ≤ oldStart ∧ oldStart ≤ oldEnd ∧ 1 ≤ newStart ∧ newStart ≤ newEnd ∧ oldEnd - oldStart = newEnd - newStart)
  | .stkShiftPair _ oldA oldB newA newB =>
      decide (1 ≤ oldA ∧ 1 ≤ oldB ∧ 1 ≤ newA ∧ 1 ≤ newB ∧ oldA ≠ oldB ∧ newA ≠ newB)
  | .stkShiftList _ pairs =>
      !pairs.isEmpty &&
      pairs.all (fun kv => decide (1 ≤ kv.1 ∧ 1 ≤ kv.2)) &&
      listNodup (pairs.map Prod.fst) &&
      listNodup (pairs.map Prod.snd)
  | .stkShiftSingle _ oldStk newStk =>
      decide (1 ≤ oldStk ∧ 1 ≤ newStk)
  | .stkInsert _ newStks =>
      newStks.all (fun s => decide (1 ≤ s)) && listNodup newStks
  | .stkRepeal _ stks =>
      stks.all (fun s => decide (1 ≤ s)) && listNodup stks
  | .paraRepeal ps => listNodup ps
  | .paraRepealAndInsert repPs insAddrs =>
      listNodup repPs && insAddrs.all (fun a => decide (1 ≤ a.2)) && listNodup insAddrs
  | .paraInsert insAddrs =>
      insAddrs.all (fun a => decide (1 ≤ a.2)) && listNodup insAddrs

/-- Decidable well-formedness predicate for a full bill operation sequence. -/
def opsWellFormed (ops : List RewriteOp) : Bool :=
  ops.all opWellFormed

/-- Operational semantics of a single `RewriteOp` on `AddressState`. -/
def applyOp (st : AddressState) (op : RewriteOp) : AddressState :=
  match op with
  | .stkShiftRange p oldStart oldEnd newStart newEnd =>
      let wf := decide (1 ≤ oldStart ∧ oldStart ≤ oldEnd ∧ 1 ≤ newStart ∧ newStart ≤ newEnd ∧ oldEnd - oldStart = newEnd - newStart)
      let f : Addr → Option Addr := fun a =>
        if wf && a.1 == p && oldStart <= a.2 && a.2 <= oldEnd then
          some (p, newStart + (a.2 - oldStart))
        else none
      { baseAddrs := st.baseAddrs
        mapPre := fun pre => remapStatus pre (st.mapPre pre) f
        inserted := remapInserted st.inserted f }

  | .stkShiftPair p oldA oldB newA newB =>
      let f : Addr → Option Addr := fun a =>
        if a.1 == p && a.2 == oldA then some (p, newA)
        else if a.1 == p && a.2 == oldB then some (p, newB)
        else none
      { baseAddrs := st.baseAddrs
        mapPre := fun pre => remapStatus pre (st.mapPre pre) f
        inserted := remapInserted st.inserted f }

  | .stkShiftList p pairs =>
      let f : Addr → Option Addr := fun a =>
        if a.1 == p then
          match pairs.find? (fun kv => kv.1 == a.2) with
          | some kv => some (p, kv.2)
          | none => none
        else none
      { baseAddrs := st.baseAddrs
        mapPre := fun pre => remapStatus pre (st.mapPre pre) f
        inserted := remapInserted st.inserted f }

  | .stkShiftSingle p oldStk newStk =>
      let f : Addr → Option Addr := fun a =>
        if a.1 == p && a.2 == oldStk then some (p, newStk)
        else none
      { baseAddrs := st.baseAddrs
        mapPre := fun pre => remapStatus pre (st.mapPre pre) f
        inserted := remapInserted st.inserted f }

  | .stkInsert p newStks =>
      let added := newStks.map (fun s => (p, s))
      { baseAddrs := st.baseAddrs
        mapPre := st.mapPre
        inserted := st.inserted ++ added }

  | .stkRepeal p stks =>
      { baseAddrs := st.baseAddrs
        mapPre := fun pre =>
          match st.mapPre pre with
          | .unchanged cur =>
              if cur.1 == p && stks.contains cur.2 then .repealed else .unchanged cur
          | .shifted cur d =>
              if cur.1 == p && stks.contains cur.2 then .repealed else .shifted cur d
          | .repealed => .repealed
          | .inserted cur =>
              if cur.1 == p && stks.contains cur.2 then .repealed else .inserted cur
        inserted := st.inserted.filter (fun a => !(a.1 == p && stks.contains a.2)) }

  | .paraRepeal ps =>
      { baseAddrs := st.baseAddrs
        mapPre := fun pre =>
          match st.mapPre pre with
          | .unchanged cur => if ps.contains cur.1 then .repealed else .unchanged cur
          | .shifted cur d => if ps.contains cur.1 then .repealed else .shifted cur d
          | .repealed => .repealed
          | .inserted cur => if ps.contains cur.1 then .repealed else .inserted cur
        inserted := st.inserted.filter (fun a => !ps.contains a.1) }

  | .paraRepealAndInsert repPs insAddrs =>
      { baseAddrs := st.baseAddrs
        mapPre := fun pre =>
          match st.mapPre pre with
          | .unchanged cur => if repPs.contains cur.1 then .repealed else .unchanged cur
          | .shifted cur d => if repPs.contains cur.1 then .repealed else .shifted cur d
          | .repealed => .repealed
          | .inserted cur => if repPs.contains cur.1 then .repealed else .inserted cur
        inserted := (st.inserted.filter (fun a => !repPs.contains a.1)) ++ insAddrs }

  | .paraInsert insAddrs =>
      { baseAddrs := st.baseAddrs
        mapPre := st.mapPre
        inserted := st.inserted ++ insAddrs }

/-- Compositional execution of a sequence of bill amendment operations. -/
def applyOps (base : List Addr) (ops : List RewriteOp) : AddressState :=
  ops.foldl applyOp (initState base)

/-- Surviving pre-bill addresses (status = unchanged or shifted). -/
def survivingPre (st : AddressState) : List Addr :=
  st.baseAddrs.filter (fun a => isSurviving (st.mapPre a))

/-- Image of surviving pre-bill addresses under `st.mapPre`. -/
def survivingImage (st : AddressState) : List Addr :=
  (survivingPre st).filterMap (fun a => destOf (st.mapPre a))

/-- Explicit pairwise injectivity check on all surviving pre-bill addresses.
    Precomputes `(a, destOf (st.mapPre a))` once per surviving address for fast kernel reduction. -/
def survivingInjective (st : AddressState) : Bool :=
  let pairs := (survivingPre st).map (fun a => (a, destOf (st.mapPre a)))
  pairs.all (fun p₁ =>
    pairs.all (fun p₂ =>
      if p₁.2 == p₂.2 then p₁.1 == p₂.1 else true))

/-- Exact image predicate on surviving pre-bill addresses. -/
def hasExpectedImage (st : AddressState) (expected : List Addr) : Bool :=
  survivingImage st == expected

/-- Disjointness between surviving image and newly inserted addresses. -/
def insertedDisjoint (st : AddressState) : Bool :=
  let img := survivingImage st
  img.all (fun a => st.inserted.all (fun b => a != b))

/-- Complete post-bill address space validity: positive subsection numbers everywhere (`stk ≥ 1`),
    duplicate-free base addresses, surviving injectivity, and disjoint duplicate-free insertions. -/
def postAddressSpaceValid (st : AddressState) : Bool :=
  st.baseAddrs.all (fun a => decide (1 ≤ a.2)) &&
  (survivingImage st).all (fun a => decide (1 ≤ a.2)) &&
  st.inserted.all (fun a => decide (1 ≤ a.2)) &&
  listNodup st.baseAddrs && survivingInjective st && insertedDisjoint st && listNodup st.inserted

/-- Total post-bill existence check on `(para, stk)`. -/
def postExists (st : AddressState) (a : Addr) : Bool :=
  (survivingImage st).contains a || st.inserted.contains a

/-!
  ### General Soundness & Per-Construct Theorems (Core Lean 4, zero sorry)
-/

/-- Soundness bridge: `survivingInjective st = true` implies propositional injectivity
    on all surviving pre-bill addresses. -/
theorem survivingInjective_sound (st : AddressState)
    (h : survivingInjective st = true) :
    ∀ a ∈ survivingPre st, ∀ b ∈ survivingPre st,
      destOf (st.mapPre a) = destOf (st.mapPre b) → a = b := by
  intro a ha b hb hdest
  unfold survivingInjective at h
  have h1 := List.all_eq_true.mp h (a, destOf (st.mapPre a)) (List.mem_map_of_mem ha)
  have h2 := List.all_eq_true.mp h1 (b, destOf (st.mapPre b)) (List.mem_map_of_mem hb)
  have hbeq : (destOf (st.mapPre a) == destOf (st.mapPre b)) = true := by
    simp [hdest]
  rw [hbeq] at h2
  simpa using h2

/-- Soundness bridge: `insertedDisjoint st = true` implies propositional disjointness
    between every surviving image address and every inserted address. -/
theorem insertedDisjoint_sound (st : AddressState)
    (h : insertedDisjoint st = true) :
    ∀ a ∈ survivingImage st, ∀ b ∈ st.inserted, a ≠ b := by
  intro a ha b hb heq
  unfold insertedDisjoint at h
  have h1 := List.all_eq_true.mp h a ha
  have h2 := List.all_eq_true.mp h1 b hb
  subst heq
  simp at h2

/-- Per-construct theorem (Range Shift: `Stk. X-Y` / `Stk. X til Y`):
    The affine shift `s ↦ newStart + (s - oldStart)` is injective on `[oldStart, oldEnd]`. -/
theorem stkShiftRange_injective
    (oldStart oldEnd newStart s₁ s₂ : Nat)
    (h₁ : oldStart ≤ s₁ ∧ s₁ ≤ oldEnd)
    (h₂ : oldStart ≤ s₂ ∧ s₂ ≤ oldEnd)
    (heq : newStart + (s₁ - oldStart) = newStart + (s₂ - oldStart)) :
    s₁ = s₂ := by
  omega

/-- Per-construct theorem (Range Shift Bounds):
    Under well-formedness `oldStart ≤ oldEnd ∧ newStart ≤ newEnd ∧ oldEnd - oldStart = newEnd - newStart`,
    every `s ∈ [oldStart, oldEnd]` maps inside `[newStart, newEnd]`. -/
theorem stkShiftRange_bounds
    (oldStart oldEnd newStart newEnd s : Nat)
    (hwf : oldStart ≤ oldEnd ∧ newStart ≤ newEnd ∧ oldEnd - oldStart = newEnd - newStart)
    (hs : oldStart ≤ s ∧ s ≤ oldEnd) :
    newStart ≤ newStart + (s - oldStart) ∧ newStart + (s - oldStart) ≤ newEnd := by
  omega

/-- Per-construct theorem (Pair Shift: `Stk. X og Y bliver herefter stk. Z og W`):
    Distinct target stks `newA ≠ newB` guarantee injectivity on `{oldA, oldB}`. -/
theorem stkShiftPair_injective
    (oldA oldB newA newB : Nat)
    (hDistinct : newA ≠ newB)
    (s₁ s₂ : Nat)
    (h₁ : s₁ = oldA ∨ s₁ = oldB)
    (h₂ : s₂ = oldA ∨ s₂ = oldB)
    (hmap : (if s₁ = oldA then newA else newB) = (if s₂ = oldA then newA else newB)) :
    s₁ = s₂ := by
  by_cases hba : oldB = oldA
  · rcases h₁ with h1 | h1 <;> rcases h₂ with h2 | h2 <;> omega
  · rcases h₁ with h1 | h1 <;> rcases h₂ with h2 | h2
    · omega
    · rw [h1, h2] at hmap; simp [hba] at hmap; exact absurd hmap hDistinct
    · rw [h1, h2] at hmap; simp [hba] at hmap; exact absurd hmap.symm hDistinct
    · omega

/-- Per-construct theorem (Single Shift: `Stk. X bliver herefter stk. Y`):
    A single-element shift maps `(p, oldStk)` to `shifted (p, newStk)` when `oldStk ≠ newStk`. -/
theorem stkShiftSingle_maps
    (base : List Addr) (p oldStk newStk : Nat) (hne : oldStk ≠ newStk) :
    (applyOp (initState base) (.stkShiftSingle p oldStk newStk)).mapPre (p, oldStk)
      = .shifted (p, newStk) ((newStk : Int) - (oldStk : Int)) := by
  simp [applyOp, initState, remapStatus, hne.symm]

/-- Per-construct theorem (Combined Repeal-and-Insert: `§§ X a og X b ophæves og i stedet indsættes:`):
    Every inserted address `a ∈ insAddrs` exists in the post-bill state (`postExists = true`). -/
theorem paraRepealAndInsert_preserves_inserted
    (st : AddressState) (repPs : List Nat) (insAddrs : List Addr)
    (a : Addr) (ha : a ∈ insAddrs) :
    postExists (applyOp st (.paraRepealAndInsert repPs insAddrs)) a = true := by
  simp [postExists, applyOp, ha]

end StkRewrite
