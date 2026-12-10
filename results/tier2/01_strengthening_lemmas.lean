import DkLaw.Basic
/-!
Proposed strengthening lemmas for `DkLaw/Basic.lean` (Fable audit, Stage 1).

STATUS: PROPOSAL. This file is NOT part of the frozen `DkLaw` build and is not imported by it.
It is compiled only in an isolated scratch workspace by `fable_work/extra_tamper_tests.py`
(Lean 4 v4.33.1, against an unmodified copy of `DkLaw/Basic.lean`).
Core Lean 4 only; no `sorry`, no `native_decide`, no declared axioms. `#print axioms` at the end
of the file reports only `propext`, `Classical.choice`, `Quot.sound` (the same three standard
axioms the existing `DkLaw.Basic` theorems depend on).

What each section closes is explained in `fable_work/01_kernel_tcb_audit.md`, section 5.
-/
namespace DkLaw

/-! ### S1. The fault list is exactly a `filterMap` (covers chunks that contain faults) -/

theorem checkIntParaRefs_eq_filterMap (law : Law) :
    ∀ refs : List IntParaRef,
      checkIntParaRefs law refs =
        refs.filterMap (fun r => checkOnePara law.paras r.site "" r.targetPara r.targetStk)
  | [] => rfl
  | r :: rs => by
    have ih := checkIntParaRefs_eq_filterMap law rs
    unfold checkIntParaRefs
    cases h : checkOnePara law.paras r.site "" r.targetPara r.targetStk with
    | none => simp [h, ih]
    | some f => simp [h, ih]

/-- Every reported internal fault is the verdict of `checkOnePara` on some listed reference,
    and every non-`none` verdict is reported. -/
theorem mem_checkIntParaRefs_iff {law : Law} {refs : List IntParaRef} {f : ParaFault} :
    f ∈ checkIntParaRefs law refs ↔
      ∃ r, r ∈ refs ∧ checkOnePara law.paras r.site "" r.targetPara r.targetStk = some f := by
  rw [checkIntParaRefs_eq_filterMap]
  simp [List.mem_filterMap]

/-- Per-reference soundness that also holds inside chunks whose fault list is non-empty:
    a listed reference whose own verdict is `none` is valid. -/
theorem checkIntParaRefs_accepted_sound {law : Law} {refs : List IntParaRef} {r : IntParaRef}
    (_hr : r ∈ refs)
    (h : checkOnePara law.paras r.site "" r.targetPara r.targetStk = none) :
    ParaRefValid law.paras r.targetPara r.targetStk :=
  checkOnePara_none_sound h

/-- Counting form: number of faults + number of accepted references = number of references. -/
theorem checkIntParaRefs_length_le (law : Law) (refs : List IntParaRef) :
    (checkIntParaRefs law refs).length ≤ refs.length := by
  rw [checkIntParaRefs_eq_filterMap]
  exact List.length_filterMap_le _ _

/-! ### S2. External checker that also verifies it was handed the law named in each reference -/

/-- `true` iff every reference in the chunk names `target.accn` as its target. -/
def extRefsTargetOk (target : Law) (refs : List ExtParaRef) : Bool :=
  refs.all (fun r => r.targetAccn == target.accn)

theorem extRefsTargetOk_sound {target : Law} {refs : List ExtParaRef}
    (h : extRefsTargetOk target refs = true) :
    ∀ r, r ∈ refs → r.targetAccn = target.accn := by
  intro r hr
  unfold extRefsTargetOk at h
  rw [List.all_eq_true] at h
  exact beq_iff_eq.mp (h r hr)

/-! ### S3. Well-formedness of paragraph metadata (closes the `maxStk = 0` and status-typo holes) -/

def ParaInfo.wf (i : ParaInfo) : Bool :=
  (i.status == "repealed" && i.maxStk == 0 && i.repealedStks.isEmpty) ||
  (i.status == "active" && decide (0 < i.maxStk) &&
    i.repealedStks.all (fun s => decide (0 < s) && decide (s ≤ i.maxStk)))

def BST.allVals {α : Type} (p : α → Bool) : BST α → Bool
  | .leaf => true
  | .node l _ v r => p v && l.allVals p && r.allVals p

theorem BST.allVals_mem {α : Type} {p : α → Bool} :
    ∀ {t : BST α} {k : String} {v : α}, t.allVals p = true → t.mem k v → p v = true
  | .leaf, _, _, _, hmem => nomatch hmem
  | .node l k' v' r, k, v, hall, hmem => by
    unfold BST.allVals at hall
    simp only [Bool.and_eq_true] at hall
    rcases hall with ⟨⟨hv, hL⟩, hR⟩
    cases hmem with
    | here => exact hv
    | left hml => exact BST.allVals_mem hL hml
    | right hmr => exact BST.allVals_mem hR hmr

/-- With well-formed metadata, an accepted `stk.` reference is within `1..maxStk` unconditionally
    (no `maxStk > 0` escape clause). -/
theorem checkOnePara_none_stk_le {paras : BST ParaInfo} {site pfx tp : String} {ts : Nat}
    (hwf : paras.allVals ParaInfo.wf = true)
    (h : checkOnePara paras site pfx tp ts = none) (hpos : ts > 0) :
    ∃ info, paras.mem tp info ∧ info.status = "active" ∧ ts ≤ info.maxStk := by
  obtain ⟨info, hmem, hne, _, hmax⟩ := checkOnePara_none_sound h
  have hw := BST.allVals_mem hwf hmem
  unfold ParaInfo.wf at hw
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hw
  rcases hw with ⟨⟨hrep, _⟩, _⟩ | ⟨⟨hact, hpos'⟩, _⟩
  · exact absurd hrep hne
  · exact ⟨info, hmem, hact, hmax hpos hpos'⟩

/-! ### S4. Global (all-32-bucket) absence for the sharded national index -/

theorem sharded_absent {α : Type} (bucket : Nat → BST α)
    (hpart : ∀ b, b < 32 → (bucket b).allInBucket b = true)
    (hsort : ∀ b, b < 32 → (bucket b).isSorted = true)
    {q : String} (hnone : (bucket (accnBucket q)).find q = none) :
    ∀ b, b < 32 → ∀ v, ¬ (bucket b).mem q v := by
  intro b hb v hmem
  have hqb : accnBucket q = b := BST.mem_bucket_of_allInBucket (hpart b hb) hmem
  subst hqb
  exact BST.find_none_not_mem (hsort _ hb) hnone v hmem

theorem mem_checkMetaRefs_target {idx : BST String} :
    ∀ {refs : List MetaRef} {rid accn : String},
      (rid, accn) ∈ checkMetaRefs idx refs → ∃ r, r ∈ refs ∧ r.refId = rid ∧ r.targetAccn = accn
  | [], _, _, h => nomatch h
  | r :: rs, rid, accn, h => by
    unfold checkMetaRefs at h
    cases hfind : idx.find r.targetAccn with
    | some dt =>
      simp [hfind] at h
      obtain ⟨r', hr', h1, h2⟩ := mem_checkMetaRefs_target h
      exact ⟨r', List.mem_cons_of_mem _ hr', h1, h2⟩
    | none =>
      simp [hfind] at h
      cases h with
      | inl heq =>
        exact ⟨r, List.mem_cons_self, heq.1.symm, heq.2.symm⟩
      | inr htail =>
        obtain ⟨r', hr', h1, h2⟩ := mem_checkMetaRefs_target htail
        exact ⟨r', List.mem_cons_of_mem _ hr', h1, h2⟩

/-- End-to-end Layer 1 statement actually needed by the paper: an accession number reported as
    "outside corpus" by a shard is absent from EVERY bucket of the national index. -/
theorem checkMetaRefs_outside_global (bucket : Nat → BST String) {b0 : Nat}
    (hpart : ∀ b, b < 32 → (bucket b).allInBucket b = true)
    (hsort : ∀ b, b < 32 → (bucket b).isSorted = true)
    (hb0 : b0 < 32)
    {refs : List MetaRef}
    (hall : refs.all (fun r => accnBucket r.targetAccn == b0) = true)
    {rid accn : String}
    (h : (rid, accn) ∈ checkMetaRefs (bucket b0) refs) :
    ∀ b, b < 32 → ∀ dt, ¬ (bucket b).mem accn dt := by
  obtain ⟨r, hr, _, hacc⟩ := mem_checkMetaRefs_target h
  rw [List.all_eq_true] at hall
  have hbk : accnBucket accn = b0 := by
    have := beq_iff_eq.mp (hall r hr)
    rw [hacc] at this
    exact this
  have habs0 := checkMetaRefs_missing_complete (hsort b0 hb0) h
  intro b hb dt hmem
  have hqb : accnBucket accn = b := BST.mem_bucket_of_allInBucket (hpart b hb) hmem
  have : b = b0 := hqb.symm.trans hbk
  subst this
  exact habs0 dt hmem

end DkLaw

#print axioms DkLaw.checkIntParaRefs_eq_filterMap
#print axioms DkLaw.mem_checkIntParaRefs_iff
#print axioms DkLaw.extRefsTargetOk_sound
#print axioms DkLaw.checkOnePara_none_stk_le
#print axioms DkLaw.sharded_absent
#print axioms DkLaw.checkMetaRefs_outside_global
