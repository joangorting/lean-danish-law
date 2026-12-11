/-!
# DkHjemmel.Basic: Kernel-verified enabling-clause (`hjemmel`) structure checker

Core Lean 4 only: zero Mathlib, zero `native_decide`, zero `sorry`, zero extra axioms.

Hardened from `DkLaw.Basic` for Wave 2 Track 9 (`track9_hjemmelskontrol`):
1. `ParaStatus` is a closed inductive (`active | repealed`) rather than an unrestricted
   `String`, eliminating invalid semantic status values at the type level.
2. `checkExtParaRefsTo` strictly enforces `r.targetAccn == target.accn`, returning a
   `"target_accn_mismatch"` fault if a reference targets a different accession number,
   and `checkExtParaRefsTo_nil_sound` proves `r.targetAccn = target.accn`.
3. Sorted `BST` lookup proves both soundness (`find_some_mem`) and negative completeness
   (`find_none_not_mem`), so every verified fault is mathematically proved against the
   target statute's Layer 1 structural paragraph tree.
-/

namespace DkHjemmel

/-- Closed status domain for statutory paragraphs (eliminates arbitrary string states). -/
inductive ParaStatus where
  | active : ParaStatus
  | repealed : ParaStatus
  deriving BEq, DecidableEq, Repr

/-- Strictly sorted binary search tree keyed by `String`. -/
inductive BST (α : Type) where
  | leaf : BST α
  | node : BST α → String → α → BST α → BST α
  deriving BEq, DecidableEq, Repr

/-- Exact structural membership of key-value pair `(k, v)` anywhere in `t`. -/
inductive BST.mem {α : Type} (k : String) (v : α) : BST α → Prop where
  | here (l r : BST α) : BST.mem k v (.node l k v r)
  | left {l r : BST α} {k' : String} {v' : α} : BST.mem k v l → BST.mem k v (.node l k' v' r)
  | right {l r : BST α} {k' : String} {v' : α} : BST.mem k v r → BST.mem k v (.node l k' v' r)

/-- Check that every key in `t` satisfies `lo < k < hi` (with `Option` bounds). -/
def BST.isSortedBounds {α : Type} : BST α → Option String → Option String → Bool
  | .leaf, _, _ => true
  | .node l k _ r, lo, hi =>
    let okLo := match lo with | none => true | some a => decide (a < k)
    let okHi := match hi with | none => true | some b => decide (k < b)
    okLo && okHi && l.isSortedBounds lo (some k) && r.isSortedBounds (some k) hi

def BST.isSorted {α : Type} (t : BST α) : Bool :=
  t.isSortedBounds none none

/-- Deterministic `O(log n)` lookup in a sorted `BST`. -/
def BST.find {α : Type} : BST α → String → Option α
  | .leaf, _ => none
  | .node l k v r, q =>
    if q == k then some v
    else if q < k then l.find q
    else r.find q

/-- Soundness: if `BST.find` returns `some v`, then `(q, v)` is structurally in `t`. -/
theorem BST.find_some_mem {α : Type} :
    ∀ (t : BST α) (q : String) (v : α), t.find q = some v → t.mem q v
  | .leaf, _, _, h => by simp [BST.find] at h
  | .node l k v' r, q, v, h => by
    unfold BST.find at h
    by_cases hEq : (q == k) = true
    · simp [hEq] at h
      have hqk : q = k := beq_iff_eq.mp hEq
      subst hqk
      subst h
      exact BST.mem.here l r
    · simp [hEq] at h
      by_cases hLt : q < k
      · simp [hLt] at h
        exact BST.mem.left (BST.find_some_mem l q v h)
      · simp [hLt] at h
        exact BST.mem.right (BST.find_some_mem r q v h)

/-- Helper: every key in a `BST` passing `isSortedBounds lo hi` strictly obeys `lo` and `hi`. -/
theorem BST.mem_bounds_of_isSorted {α : Type} :
    ∀ {t : BST α} {lo hi : Option String} {k : String} {v : α},
      t.isSortedBounds lo hi = true →
      t.mem k v →
      (∀ a, lo = some a → a < k) ∧ (∀ b, hi = some b → k < b)
  | .leaf, _, _, _, _, _, hmem => nomatch hmem
  | .node l k' v' r, lo, hi, k, v, hsort, hmem => by
    unfold BST.isSortedBounds at hsort
    simp only [Bool.and_eq_true] at hsort
    rcases hsort with ⟨⟨⟨hokLo, hokHi⟩, hL⟩, hR⟩
    have hLo_k' : ∀ a, lo = some a → a < k' := by
      intro a ha; subst ha; exact of_decide_eq_true hokLo
    have hHi_k' : ∀ b, hi = some b → k' < b := by
      intro b hb; subst hb; exact of_decide_eq_true hokHi
    cases hmem with
    | here =>
      exact ⟨hLo_k', hHi_k'⟩
    | left hml =>
      have ⟨hl1, hl2⟩ := BST.mem_bounds_of_isSorted hL hml
      exact ⟨hl1, fun b hb => String.lt_trans (hl2 k' rfl) (hHi_k' b hb)⟩
    | right hmr =>
      have ⟨hr1, hr2⟩ := BST.mem_bounds_of_isSorted hR hmr
      exact ⟨fun a ha => String.lt_trans (hLo_k' a ha) (hr1 k' rfl), hr2⟩

/-- Lookup completeness: in any sorted `BST`, every stored `(q, v)` is found by `BST.find`. -/
theorem BST.mem_find_some_bounds {α : Type} :
    ∀ {t : BST α} {lo hi : Option String} {q : String} {v : α},
      t.isSortedBounds lo hi = true →
      t.mem q v →
      t.find q = some v
  | .leaf, _, _, _, _, _, hmem => nomatch hmem
  | .node l k' v' r, lo, hi, q, v, hsort, hmem => by
    unfold BST.isSortedBounds at hsort
    simp only [Bool.and_eq_true] at hsort
    rcases hsort with ⟨⟨⟨_, _⟩, hL⟩, hR⟩
    cases hmem with
    | here =>
      simp [BST.find]
    | left hml =>
      have hq_lt : q < k' := (BST.mem_bounds_of_isSorted hL hml).2 k' rfl
      have hne : q ≠ k' := fun h => String.lt_irrefl q (h ▸ hq_lt)
      have hbeq : (q == k') = false := beq_false_of_ne hne
      unfold BST.find
      simp [hbeq, hq_lt]
      exact BST.mem_find_some_bounds hL hml
    | right hmr =>
      have hk_lt : k' < q := (BST.mem_bounds_of_isSorted hR hmr).1 k' rfl
      have hne : q ≠ k' := fun h => String.lt_irrefl k' (h ▸ hk_lt)
      have hbeq : (q == k') = false := beq_false_of_ne hne
      have hnlt : ¬ q < k' := String.lt_asymm hk_lt
      unfold BST.find
      simp [hbeq, hnlt]
      exact BST.mem_find_some_bounds hR hmr

theorem BST.mem_find_some {α : Type} {t : BST α} {q : String} {v : α}
    (hsort : t.isSorted = true) (hmem : t.mem q v) : t.find q = some v :=
  BST.mem_find_some_bounds hsort hmem

/-- Complete equivalence: in a sorted `BST`, `find q = some v` iff `(q, v)` is in `t`. -/
theorem BST.find_eq_some_iff_mem {α : Type} {t : BST α} {q : String} {v : α}
    (hsort : t.isSorted = true) : t.find q = some v ↔ t.mem q v :=
  ⟨BST.find_some_mem t q v, BST.mem_find_some hsort⟩

/-- Negative completeness: if `t.isSorted = true` and `t.find q = none`,
    then NO value `v` exists for key `q` anywhere in `t`. -/
theorem BST.find_none_not_mem {α : Type} {t : BST α} {q : String}
    (hsort : t.isSorted = true) (hnone : t.find q = none) : ∀ v, ¬ t.mem q v := by
  intro v hmem
  have hsome := BST.mem_find_some hsort hmem
  rw [hnone] at hsome
  exact nomatch hsome

/-- Structural metadata for one paragraph (`§`) in a Danish statute. -/
structure ParaInfo where
  status : ParaStatus
  maxStk : Nat
  repealedStks : List Nat := []
  deriving BEq, DecidableEq, Repr

/-- One Danish statutory consolidation / Act. -/
structure Law where
  accn : String
  eli : String
  docType : String
  title : String
  popularTitle : String
  paras : BST ParaInfo
  deriving BEq, DecidableEq, Repr

/-- External enabling or penal-clause reference to a target Danish statute. -/
structure ExtParaRef where
  site : String
  targetAccn : String
  targetPara : String
  targetStk : Nat
  deriving BEq, DecidableEq, Repr

/-- Fault kind returned by kernel checks. -/
structure ParaFault where
  site : String
  target : String
  reason : String
  deriving BEq, DecidableEq, Repr

/-- Check a single `(targetPara, targetStk)` against a `BST ParaInfo`. -/
def checkOnePara (paras : BST ParaInfo) (site prefixStr targetPara : String) (targetStk : Nat) :
    Option ParaFault :=
  match paras.find targetPara with
  | none =>
    some ⟨site, prefixStr ++ "§ " ++ targetPara, "missing_para"⟩
  | some info =>
    match info.status with
    | .repealed =>
      some ⟨site, prefixStr ++ "§ " ++ targetPara, "repealed_para"⟩
    | .active =>
      if targetStk > 0 && info.repealedStks.contains targetStk then
        some ⟨site, prefixStr ++ "§ " ++ targetPara ++ ", stk. " ++ toString targetStk, "repealed_stk"⟩
      else if targetStk > 0 && info.maxStk > 0 && targetStk > info.maxStk then
        some ⟨site, prefixStr ++ "§ " ++ targetPara ++ ", stk. " ++ toString targetStk, "stk_out_of_range"⟩
      else
        none

/-- Check external references against a target law, strictly enforcing `r.targetAccn == target.accn`. -/
def checkExtParaRefsTo (target : Law) : List ExtParaRef → List ParaFault
  | [] => []
  | r :: rs =>
    let rest := checkExtParaRefsTo target rs
    if r.targetAccn != target.accn then
      ⟨r.site, r.targetAccn ++ " § " ++ r.targetPara, "target_accn_mismatch"⟩ :: rest
    else if r.targetPara == "" then
      rest
    else
      match checkOnePara target.paras r.site (target.accn ++ " ") r.targetPara r.targetStk with
      | some f => f :: rest
      | none => rest

/-! ## End-to-End Checker Soundness & Negative Completeness Theorems -/

/-- Semantic validity of a single `(targetPara, targetStk)` reference against a paragraph BST. -/
def ParaRefValid (paras : BST ParaInfo) (targetPara : String) (targetStk : Nat) : Prop :=
  ∃ info : ParaInfo,
    paras.mem targetPara info ∧
    info.status = ParaStatus.active ∧
    (targetStk > 0 → info.repealedStks.contains targetStk = false) ∧
    (targetStk > 0 → info.maxStk > 0 → targetStk ≤ info.maxStk)

/-- End-to-end soundness of `checkOnePara`: returning `none` guarantees mathematical existence
    of an active target paragraph satisfying all `stk.` bounds in the BST. -/
theorem checkOnePara_none_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    (h : checkOnePara paras site pfx targetPara targetStk = none) :
    ParaRefValid paras targetPara targetStk := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp [hfind] at h
  | some info =>
    simp only [hfind] at h
    have hmem := BST.find_some_mem paras targetPara info hfind
    cases hst : info.status with
    | repealed =>
      simp [hst] at h
    | active =>
      simp only [hst] at h
      split at h
      · cases h
      · rename_i hnotrstk
        split at h
        · cases h
        · rename_i hnotoob
          refine ⟨info, hmem, hst, ?_, ?_⟩
          · intro hpos
            cases hc : info.repealedStks.contains targetStk with
            | false => rfl
            | true =>
              exfalso
              apply hnotrstk
              rw [hc]
              simp [hpos]
          · intro hpos hmax
            exact Nat.le_of_not_gt fun hgt =>
              hnotoob (by simp [hpos, hmax, hgt])

/-- End-to-end negative completeness of `checkOnePara`: reporting `"missing_para"` on a sorted BST
    mathematically guarantees no entry for `targetPara` exists anywhere in `paras`. -/
theorem checkOnePara_missing_complete {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (hsort : paras.isSorted = true)
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "missing_para") :
    ∀ info, ¬ paras.mem targetPara info := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    exact BST.find_none_not_mem hsort hfind
  | some info =>
    simp only [hfind] at h
    cases hst : info.status with
    | repealed =>
      simp [hst] at h; cases h; simp at hreason
    | active =>
      simp only [hst] at h
      split at h
      · cases h; simp at hreason
      · split at h
        · cases h; simp at hreason
        · cases h

/-- End-to-end soundness of `"repealed_para"` faults. -/
theorem checkOnePara_repealed_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "repealed_para") :
    ∃ info, paras.mem targetPara info ∧ info.status = ParaStatus.repealed := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp only [hfind] at h; cases h; simp at hreason
  | some info =>
    simp only [hfind] at h
    cases hst : info.status with
    | repealed =>
      exact ⟨info, BST.find_some_mem paras targetPara info hfind, hst⟩
    | active =>
      simp only [hst] at h
      split at h
      · cases h; simp at hreason
      · split at h
        · cases h; simp at hreason
        · cases h

/-- End-to-end soundness of `"repealed_stk"` faults. -/
theorem checkOnePara_repealed_stk_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "repealed_stk") :
    ∃ info, paras.mem targetPara info ∧ info.status = ParaStatus.active ∧
      targetStk > 0 ∧ info.repealedStks.contains targetStk = true := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp only [hfind] at h; cases h; simp at hreason
  | some info =>
    simp only [hfind] at h
    cases hst : info.status with
    | repealed =>
      simp [hst] at h; cases h; simp at hreason
    | active =>
      simp only [hst] at h
      split at h
      · rename_i hrstk
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hrstk
        exact ⟨info, BST.find_some_mem paras targetPara info hfind, hst, hrstk.1, hrstk.2⟩
      · split at h
        · cases h; simp at hreason
        · cases h

/-- End-to-end soundness of `"stk_out_of_range"` faults. -/
theorem checkOnePara_stk_oob_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "stk_out_of_range") :
    ∃ info, paras.mem targetPara info ∧ info.status = ParaStatus.active ∧
      targetStk > 0 ∧ info.maxStk > 0 ∧ targetStk > info.maxStk := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp only [hfind] at h; cases h; simp at hreason
  | some info =>
    simp only [hfind] at h
    cases hst : info.status with
    | repealed =>
      simp [hst] at h; cases h; simp at hreason
    | active =>
      simp only [hst] at h
      split at h
      · cases h; simp at hreason
      · split at h
        · rename_i hoob
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hoob
          exact ⟨info, BST.find_some_mem paras targetPara info hfind, hst, hoob.1.1, hoob.1.2, hoob.2⟩
        · cases h

/-- List-level soundness for cross-law references: passing `checkExtParaRefsTo` proves BOTH
    exact `targetAccn` identity AND paragraph validity. -/
theorem checkExtParaRefsTo_nil_sound {target : Law} :
    ∀ {refs : List ExtParaRef},
      checkExtParaRefsTo target refs = [] →
      ∀ r, r ∈ refs → r.targetAccn = target.accn ∧ (r.targetPara ≠ "" → ParaRefValid target.paras r.targetPara r.targetStk)
  | [], _, _, hmem => nomatch hmem
  | r :: rs, h, r', hmem => by
    unfold checkExtParaRefsTo at h
    by_cases hne_accn : (r.targetAccn != target.accn) = true
    · simp [hne_accn] at h
    · simp only [hne_accn] at h
      have heq_accn : r.targetAccn = target.accn := by
        have hbf : (r.targetAccn == target.accn) = true := by
          cases hcmp : (r.targetAccn == target.accn) with
          | true => rfl
          | false =>
            exfalso
            apply hne_accn
            simp [bne, hcmp]
        exact beq_iff_eq.mp hbf
      by_cases hemp : (r.targetPara == "") = true
      · simp [hemp] at h
        cases hmem with
        | head =>
          exact ⟨heq_accn, fun hne => absurd (beq_iff_eq.mp hemp) hne⟩
        | tail _ htail =>
          exact checkExtParaRefsTo_nil_sound h r' htail
      · simp [hemp] at h
        cases hchk : checkOnePara target.paras r.site (target.accn ++ " ") r.targetPara r.targetStk with
        | some f =>
          simp [hchk] at h
        | none =>
          simp [hchk] at h
          cases hmem with
          | head => exact ⟨heq_accn, fun _ => checkOnePara_none_sound hchk⟩
          | tail _ htail => exact checkExtParaRefsTo_nil_sound h r' htail

end DkHjemmel
