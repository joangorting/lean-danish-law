/-!
# RealmPartition.Basic — Kernel-Verified DK/GL/FO Partition Library (Core Lean 4 Only)

Zero Mathlib, zero `sorry`, zero `native_decide`, standard Lean 4 axioms only.
Reuses the strictly sorted BST soundness/completeness idiom from `DkLaw/Basic.lean`
as an independent isolated module (does not import or modify `DkLaw`).

## Encoding of Accession Numbers
Every accession number in the 10,142-instrument Retsinformation Tier-2 corpus matches
`^[AB]\d{11}$` (1,566 `A`-prefixed laws + 8,576 `B`-prefixed orders/decrees).
We encode each accession number as a canonical `Nat` (`AccnId`):
  - `"A" ++ d₁..d₁₁ ↦ 100000000000 + d₁..d₁₁`
  - `"B" ++ d₁..d₁₁ ↦ 200000000000 + d₁..d₁₁`
This encoding is strictly order-preserving and bijective on `^[AB]\d{11}$`, allowing
O(log n)-depth balanced BST kernel proofs via `decide` with zero recursion-depth limits.
-/

namespace RealmPartition

/-- Three-way Danish Realm jurisdiction partition. -/
inductive Realm where
  | DK : Realm
  | GL : Realm
  | FO : Realm
  deriving BEq, DecidableEq, Repr

/-- Compact canonical encoding of Retsinformation accession numbers (`^[AB]\d{11}$`). -/
abbrev AccnId := Nat

/-- Encode a 12-character Retsinformation accession string into its canonical `AccnId`. -/
def encodeAccn (s : String) : Option AccnId :=
  match s.toList with
  | p :: rest =>
    if rest.length != 11 then none
    else
      let prefixVal : Option Nat :=
        if p == 'A' then some 1
        else if p == 'B' then some 2
        else none
      match prefixVal with
      | none => none
      | some pv =>
        let parseDigits : List Char → Option Nat := fun cs =>
          cs.foldlM (fun acc c =>
            if '0' ≤ c && c ≤ '9' then some (acc * 10 + (c.toNat - '0'.toNat))
            else none) 0
        match parseDigits rest with
        | none => none
        | some d => some (pv * 100000000000 + d)
  | [] => none

/-- Strictly sorted Binary Search Tree over `AccnId`. -/
inductive BST where
  | leaf : BST
  | node : BST → AccnId → BST → BST
  deriving BEq, DecidableEq, Repr

/-- Exact structural membership of `k` anywhere in `t`. -/
inductive BST.mem (k : AccnId) : BST → Prop where
  | here (l r : BST) : BST.mem k (.node l k r)
  | left {l r : BST} {k' : AccnId} : BST.mem k l → BST.mem k (.node l k' r)
  | right {l r : BST} {k' : AccnId} : BST.mem k r → BST.mem k (.node l k' r)

/-- Check that every key in `t` strictly satisfies `lo < k < hi`. -/
def BST.isSortedBounds : BST → Option AccnId → Option AccnId → Bool
  | .leaf, _, _ => true
  | .node l k r, lo, hi =>
    let okLo := match lo with | none => true | some a => decide (a < k)
    let okHi := match hi with | none => true | some b => decide (k < b)
    okLo && okHi && l.isSortedBounds lo (some k) && r.isSortedBounds (some k) hi

def BST.isSorted (t : BST) : Bool :=
  t.isSortedBounds none none

/-- Deterministic O(log n) lookup in a sorted `BST`. -/
def BST.find : BST → AccnId → Bool
  | .leaf, _ => false
  | .node l k r, q =>
    if q == k then true
    else if q < k then l.find q
    else r.find q

/-- Number of nodes in `t`. -/
def BST.size : BST → Nat
  | .leaf => 0
  | .node l _ r => l.size + 1 + r.size

/-- In-order traversal of `t` (strictly sorted list when `t.isSorted = true`). -/
def BST.toList : BST → List AccnId
  | .leaf => []
  | .node l k r => l.toList ++ k :: r.toList

/-- Check that no key of `t1` is found in `t2` (O(|t1| log |t2|)). -/
def BST.allNotIn (t1 t2 : BST) : Bool :=
  match t1 with
  | .leaf => true
  | .node l k r => (!t2.find k) && l.allNotIn t2 && r.allNotIn t2

/-- Check that every key of `t1` is found in `t2` (O(|t1| log |t2|)). -/
def BST.allIn (t1 t2 : BST) : Bool :=
  match t1 with
  | .leaf => true
  | .node l k r => t2.find k && l.allIn t2 && r.allIn t2

/-- Check that every key of `t` is found in at least one of `dk`, `gl`, `fo`. -/
def BST.allIn3 (t dk gl fo : BST) : Bool :=
  match t with
  | .leaf => true
  | .node l k r => (dk.find k || gl.find k || fo.find k) && l.allIn3 dk gl fo && r.allIn3 dk gl fo

/-- Total jurisdiction lookup function induced by the three realm BSTs. -/
def realmOf (dk gl fo : BST) (k : AccnId) : Option Realm :=
  if dk.find k then some Realm.DK
  else if gl.find k then some Realm.GL
  else if fo.find k then some Realm.FO
  else none

/-! ## Core Kernel-Verified Soundness & Completeness Theorems -/

theorem BST.find_true_mem : ∀ (t : BST) (q : AccnId), t.find q = true → t.mem q
  | .leaf, _, h => by simp [BST.find] at h
  | .node l k r, q, h => by
    unfold BST.find at h
    by_cases hEq : (q == k) = true
    · have hqk : q = k := beq_iff_eq.mp hEq
      subst hqk
      exact BST.mem.here l r
    · simp [hEq] at h
      by_cases hLt : q < k
      · simp [hLt] at h
        exact BST.mem.left (BST.find_true_mem l q h)
      · simp [hLt] at h
        exact BST.mem.right (BST.find_true_mem r q h)

theorem BST.mem_bounds_of_isSorted :
    ∀ {t : BST} {lo hi : Option AccnId} {k : AccnId},
      t.isSortedBounds lo hi = true →
      t.mem k →
      (∀ a, lo = some a → a < k) ∧ (∀ b, hi = some b → k < b)
  | .leaf, _, _, _, _, hmem => nomatch hmem
  | .node l k' r, lo, hi, k, hsort, hmem => by
    unfold BST.isSortedBounds at hsort
    simp only [Bool.and_eq_true] at hsort
    rcases hsort with ⟨⟨⟨hokLo, hokHi⟩, hL⟩, hR⟩
    have hLo_k' : ∀ a, lo = some a → a < k' := by
      intro a ha; subst ha; exact of_decide_eq_true hokLo
    have hHi_k' : ∀ b, hi = some b → k' < b := by
      intro b hb; subst hb; exact of_decide_eq_true hokHi
    cases hmem with
    | here => exact ⟨hLo_k', hHi_k'⟩
    | left hml =>
      have ⟨hl1, hl2⟩ := BST.mem_bounds_of_isSorted hL hml
      exact ⟨hl1, fun b hb => Nat.lt_trans (hl2 k' rfl) (hHi_k' b hb)⟩
    | right hmr =>
      have ⟨hr1, hr2⟩ := BST.mem_bounds_of_isSorted hR hmr
      exact ⟨fun a ha => Nat.lt_trans (hLo_k' a ha) (hr1 k' rfl), hr2⟩

theorem BST.mem_find_true_bounds :
    ∀ {t : BST} {lo hi : Option AccnId} {q : AccnId},
      t.isSortedBounds lo hi = true →
      t.mem q →
      t.find q = true
  | .leaf, _, _, _, _, hmem => nomatch hmem
  | .node l k' r, lo, hi, q, hsort, hmem => by
    unfold BST.isSortedBounds at hsort
    simp only [Bool.and_eq_true] at hsort
    rcases hsort with ⟨⟨⟨_, _⟩, hL⟩, hR⟩
    cases hmem with
    | here => simp [BST.find]
    | left hml =>
      have hq_lt : q < k' := (BST.mem_bounds_of_isSorted hL hml).2 k' rfl
      have hne : q ≠ k' := Nat.ne_of_lt hq_lt
      have hbeq : (q == k') = false := beq_false_of_ne hne
      unfold BST.find
      simp [hbeq, hq_lt]
      exact BST.mem_find_true_bounds hL hml
    | right hmr =>
      have hk_lt : k' < q := (BST.mem_bounds_of_isSorted hR hmr).1 k' rfl
      have hne : q ≠ k' := Nat.ne_of_gt hk_lt
      have hbeq : (q == k') = false := beq_false_of_ne hne
      have hnlt : ¬ q < k' := Nat.not_lt_of_gt hk_lt
      unfold BST.find
      simp [hbeq, hnlt]
      exact BST.mem_find_true_bounds hR hmr

theorem BST.mem_find_true {t : BST} {q : AccnId}
    (hsort : t.isSorted = true) (hmem : t.mem q) : t.find q = true :=
  BST.mem_find_true_bounds hsort hmem

theorem BST.find_false_not_mem {t : BST} {q : AccnId}
    (hsort : t.isSorted = true) (hfalse : t.find q = false) : ¬ t.mem q := by
  intro hmem
  have htrue := BST.mem_find_true hsort hmem
  rw [hfalse] at htrue
  exact nomatch htrue

theorem BST.mem_iff_mem_toList : ∀ {t : BST} {k : AccnId}, t.mem k ↔ k ∈ t.toList
  | .leaf, _ => by
    constructor
    · intro h; exact nomatch h
    · intro h; simp [BST.toList] at h
  | .node l k' r, k => by
    constructor
    · intro h
      cases h with
      | here => simp [BST.toList]
      | left hl =>
        simp [BST.toList, BST.mem_iff_mem_toList.mp hl]
      | right hr =>
        simp [BST.toList, BST.mem_iff_mem_toList.mp hr]
    · intro h
      simp [BST.toList] at h
      rcases h with hl | rfl | hr
      · exact BST.mem.left (BST.mem_iff_mem_toList.mpr hl)
      · exact BST.mem.here l r
      · exact BST.mem.right (BST.mem_iff_mem_toList.mpr hr)

theorem BST.toList_length_eq_size : ∀ (t : BST), t.toList.length = t.size
  | .leaf => rfl
  | .node l _ r => by
    simp [BST.toList, BST.size, BST.toList_length_eq_size l, BST.toList_length_eq_size r]
    omega

private theorem pairwise_append_cons {α : Type} {R : α → α → Prop}
    {xs ys : List α} {k : α}
    (hxs : xs.Pairwise R) (hys : ys.Pairwise R)
    (hleft : ∀ x ∈ xs, R x k)
    (hright : ∀ y ∈ ys, R k y)
    (hcross : ∀ x ∈ xs, ∀ y ∈ ys, R x y) :
    (xs ++ k :: ys).Pairwise R := by
  rw [List.pairwise_append]
  refine ⟨hxs, List.pairwise_cons.mpr ⟨hright, hys⟩, ?_⟩
  intro x hx y hy
  simp at hy
  rcases hy with rfl | hy'
  · exact hleft x hx
  · exact hcross x hx y hy'

theorem BST.isSortedBounds_toList_pairwise :
    ∀ {t : BST} {lo hi : Option AccnId},
      t.isSortedBounds lo hi = true → t.toList.Pairwise (· < ·)
  | .leaf, _, _, _ => List.Pairwise.nil
  | .node l k r, lo, hi, hsort => by
    unfold BST.isSortedBounds at hsort
    simp only [Bool.and_eq_true] at hsort
    rcases hsort with ⟨⟨⟨_, _⟩, hL⟩, hR⟩
    have hl_pw := BST.isSortedBounds_toList_pairwise hL
    have hr_pw := BST.isSortedBounds_toList_pairwise hR
    have hleft : ∀ x ∈ l.toList, x < k := fun x hx =>
      (BST.mem_bounds_of_isSorted hL (BST.mem_iff_mem_toList.mpr hx)).2 k rfl
    have hright : ∀ y ∈ r.toList, k < y := fun y hy =>
      (BST.mem_bounds_of_isSorted hR (BST.mem_iff_mem_toList.mpr hy)).1 k rfl
    have hcross : ∀ x ∈ l.toList, ∀ y ∈ r.toList, x < y := fun x hx y hy =>
      Nat.lt_trans (hleft x hx) (hright y hy)
    exact pairwise_append_cons hl_pw hr_pw hleft hright hcross

/-- Strictly sorted BST yields a strictly increasing in-order list. -/
theorem BST.isSorted_toList_pairwise {t : BST} (hsort : t.isSorted = true) :
    t.toList.Pairwise (· < ·) :=
  BST.isSortedBounds_toList_pairwise hsort

/-- Strictly sorted BST yields a duplicate-free (`Nodup`) in-order list. -/
theorem BST.isSorted_toList_nodup {t : BST} (hsort : t.isSorted = true) :
    t.toList.Nodup :=
  (BST.isSorted_toList_pairwise hsort).imp (fun h => Nat.ne_of_lt h)

/-- Pairwise disjointness soundness: `t1.allNotIn t2 = true` on sorted `t2` proves `t1 ∩ t2 = ∅`. -/
theorem BST.allNotIn_sound :
    ∀ {t1 t2 : BST},
      t2.isSorted = true →
      t1.allNotIn t2 = true →
      ∀ k, t1.mem k → ¬ t2.mem k
  | .leaf, _, _, _, _, hmem => nomatch hmem
  | .node l k' r, t2, hsort2, hall, k, hmem => by
    unfold BST.allNotIn at hall
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hall
    rcases hall with ⟨⟨hk', hL⟩, hR⟩
    cases hmem with
    | here => exact BST.find_false_not_mem hsort2 hk'
    | left hml => exact BST.allNotIn_sound hsort2 hL k hml
    | right hmr => exact BST.allNotIn_sound hsort2 hR k hmr

/-- Subset soundness: `t1.allIn t2 = true` proves `t1 ⊆ t2`. -/
theorem BST.allIn_sound :
    ∀ {t1 t2 : BST}, t1.allIn t2 = true → ∀ k, t1.mem k → t2.mem k
  | .leaf, _, _, _, hmem => nomatch hmem
  | .node l k' r, t2, hall, k, hmem => by
    unfold BST.allIn at hall
    simp only [Bool.and_eq_true] at hall
    rcases hall with ⟨⟨hk', hL⟩, hR⟩
    cases hmem with
    | here => exact BST.find_true_mem t2 k' hk'
    | left hml => exact BST.allIn_sound hL k hml
    | right hmr => exact BST.allIn_sound hR k hmr

/-- Covering soundness: `t.allIn3 dk gl fo = true` proves `t ⊆ dk ∪ gl ∪ fo`. -/
theorem BST.allIn3_sound :
    ∀ {t dk gl fo : BST},
      t.allIn3 dk gl fo = true →
      ∀ k, t.mem k → dk.mem k ∨ gl.mem k ∨ fo.mem k
  | .leaf, _, _, _, _, _, hmem => nomatch hmem
  | .node l k' r, dk, gl, fo, hall, k, hmem => by
    unfold BST.allIn3 at hall
    simp only [Bool.and_eq_true, Bool.or_eq_true] at hall
    rcases hall with ⟨⟨hk', hL⟩, hR⟩
    cases hmem with
    | here =>
      rcases hk' with (hdk | hgl) | hfo
      · exact Or.inl (BST.find_true_mem dk k' hdk)
      · exact Or.inr (Or.inl (BST.find_true_mem gl k' hgl))
      · exact Or.inr (Or.inr (BST.find_true_mem fo k' hfo))
    | left hml => exact BST.allIn3_sound hL k hml
    | right hmr => exact BST.allIn3_sound hR k hmr

/-- Structural composition lemma for `BST.allIn` over split balanced subtrees. -/
theorem BST.allIn_node {l r t2 : BST} {k : AccnId}
    (hk : t2.find k = true)
    (hl : l.allIn t2 = true)
    (hr : r.allIn t2 = true) :
    (BST.node l k r).allIn t2 = true := by
  simp [BST.allIn, hk, hl, hr]

/-- Structural composition lemma for `BST.allIn3` over split balanced subtrees. -/
theorem BST.allIn3_node {l r dk gl fo : BST} {k : AccnId}
    (hk : (dk.find k || gl.find k || fo.find k) = true)
    (hl : l.allIn3 dk gl fo = true)
    (hr : r.allIn3 dk gl fo = true) :
    (BST.node l k r).allIn3 dk gl fo = true := by
  simp [BST.allIn3, hk, hl, hr]

private theorem nodup_append_of_disjoint {α : Type} {xs ys : List α}
    (hxs : xs.Nodup) (hys : ys.Nodup) (hdisj : ∀ x ∈ xs, x ∉ ys) :
    (xs ++ ys).Nodup := by
  rw [List.nodup_append]
  exact ⟨hxs, hys, fun x hx y hy hxy => hdisj x hx (hxy ▸ hy)⟩

/-- Complete formal partition certificate over the frozen corpus BST (`corpus`)
    and the three realm BSTs (`dk`, `gl`, `fo`): proves `corpus = dk ⊔ gl ⊔ fo`. -/
structure PartitionCertificate (corpus dk gl fo : BST) (expectedCard : Nat) : Prop where
  corpus_sorted_list : corpus.toList.Pairwise (· < ·)
  dk_sorted_list : dk.toList.Pairwise (· < ·)
  gl_sorted_list : gl.toList.Pairwise (· < ·)
  fo_sorted_list : fo.toList.Pairwise (· < ·)
  corpus_nodup : corpus.toList.Nodup
  dk_nodup : dk.toList.Nodup
  gl_nodup : gl.toList.Nodup
  fo_nodup : fo.toList.Nodup
  disjoint_dk_gl : ∀ k, dk.mem k → ¬ gl.mem k
  disjoint_dk_fo : ∀ k, dk.mem k → ¬ fo.mem k
  disjoint_gl_fo : ∀ k, gl.mem k → ¬ fo.mem k
  exact_union_covering : ∀ k, corpus.mem k ↔ (dk.mem k ∨ gl.mem k ∨ fo.mem k)
  corpus_card : corpus.toList.length = expectedCard
  union_nodup : (dk.toList ++ gl.toList ++ fo.toList).Nodup
  union_card : (dk.toList ++ gl.toList ++ fo.toList).length = expectedCard
  total_unique_realm : ∀ k, corpus.mem k →
    ∃ r : Realm, realmOf dk gl fo k = some r ∧ ∀ r', realmOf dk gl fo k = some r' → r' = r

/-- Master verification theorem turning `decide`-discharged kernel checks into `PartitionCertificate`. -/
theorem verify_partition
    (corpus dk gl fo : BST) (expectedCard : Nat)
    (hcorpus_s : corpus.isSorted = true)
    (hdk_s : dk.isSorted = true)
    (hgl_s : gl.isSorted = true)
    (hfo_s : fo.isSorted = true)
    (hdisj_gl_dk : gl.allNotIn dk = true)
    (hdisj_fo_dk : fo.allNotIn dk = true)
    (hdisj_fo_gl : fo.allNotIn gl = true)
    (hcorpus_in_union : corpus.allIn3 dk gl fo = true)
    (hdk_in_corpus : dk.allIn corpus = true)
    (hgl_in_corpus : gl.allIn corpus = true)
    (hfo_in_corpus : fo.allIn corpus = true)
    (hcorpus_card : corpus.size = expectedCard)
    (hcard_sum : dk.size + gl.size + fo.size = expectedCard) :
    PartitionCertificate corpus dk gl fo expectedCard := by
  have hcorpus_pw := BST.isSorted_toList_pairwise hcorpus_s
  have hdk_pw := BST.isSorted_toList_pairwise hdk_s
  have hgl_pw := BST.isSorted_toList_pairwise hgl_s
  have hfo_pw := BST.isSorted_toList_pairwise hfo_s
  have hcorpus_nd := BST.isSorted_toList_nodup hcorpus_s
  have hdk_nd := BST.isSorted_toList_nodup hdk_s
  have hgl_nd := BST.isSorted_toList_nodup hgl_s
  have hfo_nd := BST.isSorted_toList_nodup hfo_s
  have h_gl_not_dk := BST.allNotIn_sound hdk_s hdisj_gl_dk
  have h_fo_not_dk := BST.allNotIn_sound hdk_s hdisj_fo_dk
  have h_fo_not_gl := BST.allNotIn_sound hgl_s hdisj_fo_gl
  have h_dk_not_gl : ∀ k, dk.mem k → ¬ gl.mem k := fun k hdk hgl => h_gl_not_dk k hgl hdk
  have h_dk_not_fo : ∀ k, dk.mem k → ¬ fo.mem k := fun k hdk hfo => h_fo_not_dk k hfo hdk
  have h_gl_not_fo : ∀ k, gl.mem k → ¬ fo.mem k := fun k hgl hfo => h_fo_not_gl k hfo hgl
  have h_cov : ∀ k, corpus.mem k ↔ (dk.mem k ∨ gl.mem k ∨ fo.mem k) := by
    intro k
    constructor
    · exact BST.allIn3_sound hcorpus_in_union k
    · intro h
      rcases h with hdk | hgl | hfo
      · exact BST.allIn_sound hdk_in_corpus k hdk
      · exact BST.allIn_sound hgl_in_corpus k hgl
      · exact BST.allIn_sound hfo_in_corpus k hfo
  have h_corpus_len : corpus.toList.length = expectedCard := by
    rw [BST.toList_length_eq_size]
    exact hcorpus_card
  have h_dkgl_nd : (dk.toList ++ gl.toList).Nodup :=
    nodup_append_of_disjoint hdk_nd hgl_nd fun x hx hgx =>
      h_dk_not_gl x (BST.mem_iff_mem_toList.mpr hx) (BST.mem_iff_mem_toList.mpr hgx)
  have h_union_nd : (dk.toList ++ gl.toList ++ fo.toList).Nodup :=
    nodup_append_of_disjoint h_dkgl_nd hfo_nd fun x hx hfx => by
      simp at hx
      rcases hx with hdx | hgx
      · exact h_dk_not_fo x (BST.mem_iff_mem_toList.mpr hdx) (BST.mem_iff_mem_toList.mpr hfx)
      · exact h_gl_not_fo x (BST.mem_iff_mem_toList.mpr hgx) (BST.mem_iff_mem_toList.mpr hfx)
  have h_union_len : (dk.toList ++ gl.toList ++ fo.toList).length = expectedCard := by
    simp [BST.toList_length_eq_size]
    omega
  have h_total : ∀ k, corpus.mem k →
      ∃ r : Realm, realmOf dk gl fo k = some r ∧ ∀ r', realmOf dk gl fo k = some r' → r' = r := by
    intro k hk_corpus
    have hk := (h_cov k).mp hk_corpus
    rcases hk with hdk | hgl | hfo
    · refine ⟨Realm.DK, ?_, ?_⟩
      · unfold realmOf
        rw [BST.mem_find_true hdk_s hdk]
        rfl
      · intro r hr
        unfold realmOf at hr
        rw [BST.mem_find_true hdk_s hdk] at hr
        simp at hr
        exact hr.symm
    · have hnotdk : dk.find k = false := by
        cases hf : dk.find k with
        | false => rfl
        | true => exact absurd hgl (h_dk_not_gl k (BST.find_true_mem dk k hf))
      refine ⟨Realm.GL, ?_, ?_⟩
      · unfold realmOf
        rw [hnotdk, BST.mem_find_true hgl_s hgl]
        rfl
      · intro r hr
        unfold realmOf at hr
        rw [hnotdk, BST.mem_find_true hgl_s hgl] at hr
        simp at hr
        exact hr.symm
    · have hnotdk : dk.find k = false := by
        cases hf : dk.find k with
        | false => rfl
        | true => exact absurd hfo (h_dk_not_fo k (BST.find_true_mem dk k hf))
      have hnotgl : gl.find k = false := by
        cases hf : gl.find k with
        | false => rfl
        | true => exact absurd hfo (h_gl_not_fo k (BST.find_true_mem gl k hf))
      refine ⟨Realm.FO, ?_, ?_⟩
      · unfold realmOf
        rw [hnotdk, hnotgl, BST.mem_find_true hfo_s hfo]
        rfl
      · intro r hr
        unfold realmOf at hr
        rw [hnotdk, hnotgl, BST.mem_find_true hfo_s hfo] at hr
        simp at hr
        exact hr.symm
  exact {
    corpus_sorted_list := hcorpus_pw
    dk_sorted_list := hdk_pw
    gl_sorted_list := hgl_pw
    fo_sorted_list := hfo_pw
    corpus_nodup := hcorpus_nd
    dk_nodup := hdk_nd
    gl_nodup := hgl_nd
    fo_nodup := hfo_nd
    disjoint_dk_gl := h_dk_not_gl
    disjoint_dk_fo := h_dk_not_fo
    disjoint_gl_fo := h_gl_not_fo
    exact_union_covering := h_cov
    corpus_card := h_corpus_len
    union_nodup := h_union_nd
    union_card := h_union_len
    total_unique_realm := h_total
  }

end RealmPartition
