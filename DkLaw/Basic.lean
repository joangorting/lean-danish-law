/-!
# DkLaw.Basic: Kernel-verified structure and cross-reference checker for Danish law

Core Lean 4 only: zero Mathlib, zero `native_decide`, zero `sorry`, zero extra axioms.

## Formal Soundness & Completeness of the Sorted BST
Each law's structural elements (and the national document index) are stored in a
strictly sorted Binary Search Tree (`BST`). Before checking references, Lean's kernel
verifies `BST.isSorted = true` once per law (`O(n)`).

Unlike untrusted position witnesses, this module **proves inside Lean 4's kernel**:
- `BST.find_some_mem`: `t.find q = some v → t.mem q v` (soundness)
- `BST.find_none_not_mem`: `t.isSorted = true → t.find q = none → ∀ v, ¬ t.mem q v` (completeness)
- `BST.find_eq_some_iff_mem`: `t.isSorted = true → (t.find q = some v ↔ t.mem q v)`

Therefore, every verified positive hit proves the target exists with exact metadata `v`,
and every verified negative miss proves the target is **mathematically absent** from
the law's entire structural tree.
-/

namespace DkLaw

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

/-- Structural metadata for one paragraph (`§`) in a Danish law.
    - `status`: `"active"` or `"repealed"` (e.g. `(Ophævet)`).
    - `maxStk`: highest explicit `Stk.` number observed (`1` for single active stk, `0` if repealed/unknown).
    - `repealedStks`: explicitly repealed `stk.` numbers inside an active paragraph. -/
structure ParaInfo where
  status : String
  maxStk : Nat
  repealedStks : List Nat := []
  deriving BEq, DecidableEq, Repr

/-- One Danish law / statutory consolidation / executive order. -/
structure Law where
  accn : String
  eli : String
  docType : String
  title : String
  popularTitle : String
  paras : BST ParaInfo
  deriving BEq, DecidableEq, Repr

/-- Layer 1: Official XML `<Meta>` document-level reference (`<Ref_Accn>`). -/
structure MetaRef where
  refId : String      -- e.g. "change_1", "concerns_1", "authority_1"
  targetAccn : String -- e.g. "A20240167430"
  deriving BEq, DecidableEq, Repr

/-- Layer 2A: Internal paragraph / stk reference within the same law.
    - `site`: citing location, e.g. `"§ 12, stk. 2"`
    - `targetPara`: normalized paragraph number, e.g. `"14"`, `"14 a"`
    - `targetStk`: `0` if no specific `stk.` is cited, otherwise `1, 2, ...` -/
structure IntParaRef where
  site : String
  targetPara : String
  targetStk : Nat
  deriving BEq, DecidableEq, Repr

/-- Layer 2B: External reference to another Danish law in the corpus. -/
structure ExtParaRef where
  site : String
  targetAccn : String
  targetPara : String  -- `""` if referencing the whole law without a specific paragraph
  targetStk : Nat      -- `0` if no specific `stk.`
  deriving BEq, DecidableEq, Repr

/-- Fault kind returned by kernel checks. -/
structure ParaFault where
  site : String
  target : String
  reason : String
  deriving BEq, DecidableEq, Repr

/-- Helper to check a single `(targetPara, targetStk)` against a `BST ParaInfo`. -/
def checkOnePara (paras : BST ParaInfo) (site prefixStr targetPara : String) (targetStk : Nat) :
    Option ParaFault :=
  match paras.find targetPara with
  | none =>
    some ⟨site, prefixStr ++ "§ " ++ targetPara, "missing_para"⟩
  | some info =>
    if info.status == "repealed" then
      some ⟨site, prefixStr ++ "§ " ++ targetPara, "repealed_para"⟩
    else if targetStk > 0 && info.repealedStks.contains targetStk then
      some ⟨site, prefixStr ++ "§ " ++ targetPara ++ ", stk. " ++ toString targetStk, "repealed_stk"⟩
    else if targetStk > 0 && info.maxStk > 0 && targetStk > info.maxStk then
      some ⟨site, prefixStr ++ "§ " ++ targetPara ++ ", stk. " ++ toString targetStk, "stk_out_of_range"⟩
    else
      none

/-- Check internal paragraph & stk references against `law.paras`.
    Flags:
    - `"missing_para"`: paragraph key is not in the law at all
    - `"repealed_para"`: paragraph exists only as an `(Ophævet)` placeholder
    - `"repealed_stk"`: cited `stk. N` is explicitly `(Ophævet)` inside an active paragraph
    - `"stk_out_of_range"`: cited `stk. N` exceeds `maxStk` of an active paragraph (when `maxStk > 0`) -/
def checkIntParaRefs (law : Law) : List IntParaRef → List ParaFault
  | [] => []
  | r :: rs =>
    let rest := checkIntParaRefs law rs
    match checkOnePara law.paras r.site "" r.targetPara r.targetStk with
    | some f => f :: rest
    | none => rest

/-- Check external references against a target law (passed directly so Lean checks in O(log n)). -/
def checkExtParaRefsTo (target : Law) : List ExtParaRef → List ParaFault
  | [] => []
  | r :: rs =>
    let rest := checkExtParaRefsTo target rs
    if r.targetPara == "" then
      rest
    else
      match checkOnePara target.paras r.site (target.accn ++ " ") r.targetPara r.targetStk with
      | some f => f :: rest
      | none => rest

/-- Check Layer 1 official `<Ref_Accn>` entries against the index of valid corpus documents.
    Returns references whose `targetAccn` is not in the valid-document BST (e.g. historical/repealed/external). -/
def checkMetaRefs (validIndex : BST String) : List MetaRef → List (String × String)
  | [] => []
  | r :: rs =>
    let rest := checkMetaRefs validIndex rs
    match validIndex.find r.targetAccn with
    | some _ => rest
    | none => (r.refId, r.targetAccn) :: rest

/-! ## End-to-End Checker Soundness & Negative Completeness Theorems -/

/-- Semantic validity of a single `(targetPara, targetStk)` reference against a paragraph BST. -/
def ParaRefValid (paras : BST ParaInfo) (targetPara : String) (targetStk : Nat) : Prop :=
  ∃ info : ParaInfo,
    paras.mem targetPara info ∧
    info.status ≠ "repealed" ∧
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
    split at h
    · cases h
    · rename_i hnotrep
      have hne_rep : info.status ≠ "repealed" := fun heq => hnotrep (by simp [heq])
      split at h
      · cases h
      · rename_i hnotrstk
        split at h
        · cases h
        · rename_i hnotoob
          refine ⟨info, hmem, hne_rep, ?_, ?_⟩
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
    split at h
    · cases h; simp at hreason
    · split at h
      · cases h; simp at hreason
      · split at h
        · cases h; simp at hreason
        · cases h

/-- End-to-end soundness of `"repealed_para"` faults. -/
theorem checkOnePara_repealed_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "repealed_para") :
    ∃ info, paras.mem targetPara info ∧ info.status = "repealed" := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp only [hfind] at h; cases h; simp at hreason
  | some info =>
    simp only [hfind] at h
    split at h
    · rename_i hrep
      exact ⟨info, BST.find_some_mem paras targetPara info hfind, beq_iff_eq.mp hrep⟩
    · split at h
      · cases h; simp at hreason
      · split at h
        · cases h; simp at hreason
        · cases h

/-- End-to-end soundness of `"repealed_stk"` faults. -/
theorem checkOnePara_repealed_stk_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "repealed_stk") :
    ∃ info, paras.mem targetPara info ∧ info.status ≠ "repealed" ∧
      targetStk > 0 ∧ info.repealedStks.contains targetStk = true := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp only [hfind] at h; cases h; simp at hreason
  | some info =>
    simp only [hfind] at h
    split at h
    · cases h; simp at hreason
    · rename_i hnotrep
      split at h
      · rename_i hrstk
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hrstk
        have hne : info.status ≠ "repealed" := fun heq => hnotrep (by simp [heq])
        exact ⟨info, BST.find_some_mem paras targetPara info hfind, hne, hrstk.1, hrstk.2⟩
      · split at h
        · cases h; simp at hreason
        · cases h

/-- End-to-end soundness of `"stk_out_of_range"` faults. -/
theorem checkOnePara_stk_oob_sound {paras : BST ParaInfo} {site pfx targetPara : String} {targetStk : Nat}
    {f : ParaFault}
    (h : checkOnePara paras site pfx targetPara targetStk = some f)
    (hreason : f.reason = "stk_out_of_range") :
    ∃ info, paras.mem targetPara info ∧ info.status ≠ "repealed" ∧
      targetStk > 0 ∧ info.maxStk > 0 ∧ targetStk > info.maxStk := by
  unfold checkOnePara at h
  cases hfind : paras.find targetPara with
  | none =>
    simp only [hfind] at h; cases h; simp at hreason
  | some info =>
    simp only [hfind] at h
    split at h
    · cases h; simp at hreason
    · rename_i hnotrep
      split at h
      · cases h; simp at hreason
      · split at h
        · rename_i hoob
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hoob
          have hne : info.status ≠ "repealed" := fun heq => hnotrep (by simp [heq])
          exact ⟨info, BST.find_some_mem paras targetPara info hfind, hne, hoob.1.1, hoob.1.2, hoob.2⟩
        · cases h

/-- List-level soundness: when `checkIntParaRefs law refs = []`, every reference in `refs` is valid. -/
theorem checkIntParaRefs_nil_sound {law : Law} :
    ∀ {refs : List IntParaRef},
      checkIntParaRefs law refs = [] →
      ∀ r, r ∈ refs → ParaRefValid law.paras r.targetPara r.targetStk
  | [], _, _, hmem => nomatch hmem
  | r :: rs, h, r', hmem => by
    unfold checkIntParaRefs at h
    cases hchk : checkOnePara law.paras r.site "" r.targetPara r.targetStk with
    | some f =>
      simp [hchk] at h
    | none =>
      simp [hchk] at h
      cases hmem with
      | head => exact checkOnePara_none_sound hchk
      | tail _ htail => exact checkIntParaRefs_nil_sound h r' htail

/-- List-level soundness for cross-law references. -/
theorem checkExtParaRefsTo_nil_sound {target : Law} :
    ∀ {refs : List ExtParaRef},
      checkExtParaRefsTo target refs = [] →
      ∀ r, r ∈ refs → r.targetPara ≠ "" → ParaRefValid target.paras r.targetPara r.targetStk
  | [], _, _, hmem, _ => nomatch hmem
  | r :: rs, h, r', hmem, hne => by
    unfold checkExtParaRefsTo at h
    by_cases hemp : (r.targetPara == "") = true
    · simp [hemp] at h
      cases hmem with
      | head =>
        exfalso
        exact hne (beq_iff_eq.mp hemp)
      | tail _ htail =>
        exact checkExtParaRefsTo_nil_sound h r' htail hne
    · simp [hemp] at h
      cases hchk : checkOnePara target.paras r.site (target.accn ++ " ") r.targetPara r.targetStk with
      | some f =>
        simp [hchk] at h
      | none =>
        simp [hchk] at h
        cases hmem with
        | head => exact checkOnePara_none_sound hchk
        | tail _ htail => exact checkExtParaRefsTo_nil_sound h r' htail hne

/-- Layer 1 soundness: when `checkMetaRefs validIndex refs = []`, every `<Ref_Accn>` exists in `validIndex`. -/
theorem checkMetaRefs_nil_sound {validIndex : BST String} :
    ∀ {refs : List MetaRef},
      checkMetaRefs validIndex refs = [] →
      ∀ r, r ∈ refs → ∃ docType, validIndex.mem r.targetAccn docType
  | [], _, _, hmem => nomatch hmem
  | r :: rs, h, r', hmem => by
    unfold checkMetaRefs at h
    cases hfind : validIndex.find r.targetAccn with
    | none =>
      simp [hfind] at h
    | some dt =>
      simp [hfind] at h
      cases hmem with
      | head => exact ⟨dt, BST.find_some_mem validIndex r.targetAccn dt hfind⟩
      | tail _ htail => exact checkMetaRefs_nil_sound h r' htail

/-- Layer 1 negative completeness: every `(refId, accn)` reported outside a sorted `validIndex`
    is mathematically absent from the entire national corpus index. -/
theorem checkMetaRefs_missing_complete {validIndex : BST String}
    (hsort : validIndex.isSorted = true) :
    ∀ {refs : List MetaRef} {rid accn : String},
      (rid, accn) ∈ checkMetaRefs validIndex refs →
      ∀ docType, ¬ validIndex.mem accn docType
  | [], _, _, hmem => nomatch hmem
  | r :: rs, rid, accn, hmem => by
    unfold checkMetaRefs at hmem
    cases hfind : validIndex.find r.targetAccn with
    | some dt =>
      simp [hfind] at hmem
      exact checkMetaRefs_missing_complete hsort hmem
    | none =>
      simp [hfind] at hmem
      cases hmem with
      | inl heq =>
        rcases heq with ⟨_, rfl⟩
        exact BST.find_none_not_mem hsort hfind
      | inr htail =>
        exact checkMetaRefs_missing_complete hsort htail

/-! ## Sharded National Index Partitioning (O(1)-Sized Bucket Verification for 10,000+ Acts) -/

/-- Deterministic bucket function partitioning accession numbers across 32 shards. -/
def accnBucket (s : String) : Nat :=
  (s.toUTF8.foldl (fun acc b => (acc * 5 + b.toNat) % 32) 0) % 32

/-- Verify that every key stored in a bucket BST hashes to bucket `b`. -/
def BST.allInBucket {α : Type} (b : Nat) : BST α → Bool
  | .leaf => true
  | .node l k _ r => (accnBucket k == b) && l.allInBucket b && r.allInBucket b

/-- Partition soundness: every `(k, v)` in a bucket passing `allInBucket b` has `accnBucket k = b`. -/
theorem BST.mem_bucket_of_allInBucket {α : Type} {b : Nat} :
    ∀ {t : BST α} {k : String} {v : α},
      t.allInBucket b = true → t.mem k v → accnBucket k = b
  | .leaf, _, _, _, hmem => nomatch hmem
  | .node l k' _ r, k, v, hall, hmem => by
    unfold BST.allInBucket at hall
    simp only [Bool.and_eq_true, beq_iff_eq] at hall
    rcases hall with ⟨⟨hk', hL⟩, hR⟩
    cases hmem with
    | here => exact hk'
    | left hml => exact BST.mem_bucket_of_allInBucket hL hml
    | right hmr => exact BST.mem_bucket_of_allInBucket hR hmr

/-- Global negative completeness across disjoint buckets: if `q` hashes to bucket `b`,
    is absent from sorted bucket `b`, and every other bucket `b'` passes `allInBucket b'`,
    then `q` cannot exist in ANY bucket of the national index. -/
theorem BST.bucket_disjoint_not_mem {α : Type} {b b' : Nat} {t' : BST α} {q : String}
    (hne : b ≠ b')
    (hpart : t'.allInBucket b' = true)
    (hq : accnBucket q = b) :
    ∀ v, ¬ t'.mem q v := by
  intro v hmem
  have hqb' := BST.mem_bucket_of_allInBucket hpart hmem
  exact hne (hq.symm.trans hqb')

end DkLaw
