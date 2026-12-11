/-!
# DkTimeline.Model: Time-Indexed Statutory Graph & Blast-Radius Formalization

Core Lean 4 (`v4.33.1`) only:
- Zero Mathlib
- Zero `sorry`
- Zero `native_decide`
- Standard axioms only (`[propext, Classical.choice, Quot.sound]` or empty)

This module models Danish legislation as a **time-indexed statutory graph** `LawState tl t`
evaluated across arbitrary ISO-encoded calendar dates (`YYYYMMDD : Nat`), including the
four concrete Track 1 milestones:
- `2026-12-10` (`20261210`)
- `2027-01-01` (`20270101`)
- `2028-01-10` (`20280110`)
- `2030-01-10` (`20300110`)

Phase C upgrades addressing every Phase B audit finding:
1. `SecId.subsumes`: paragraph-to-subsection hierarchy matching (`stk = 0` subsumes `stk > 0`),
   so repealing an entire paragraph `§ 157` provably captures citations to `§ 157, stk. 1`,
   `§ 157, stk. 2`, etc.
2. `Jurisdiction` (`dk | gl | fo`): explicit territorial separation so Greenlandic and Faroese
   royal-decree orders (`anordning`) are excluded from metropolitan Danish repeal blast radii.
3. Genuine repeal guard in `blastRadiusAt` via `LawTimeline.sectionRepealedAtBool`:
   `blast_radius_complete` genuinely uses `hRepealed`, and `blast_radius_empty_when_not_repealed`
   / `blast_radius_empty_when_active` prove that active sections cannot produce spurious repeal
   blast-radius hits.
4. Kernel-verified deduplication in `blastRadiusInstruments` (`dedup`), with both
   `blast_radius_instruments_nodup` (`List.Nodup`) and `blast_radius_instruments_complete`.
-/

namespace DkTimeline

/-- Calendar date encoded as `YYYYMMDD : Nat` so `<` and `≤` are total and kernel-decidable. -/
abbrev Date := Nat

def t2026_12_10 : Date := 20261210
def t2027_01_01 : Date := 20270101
def t2028_01_10 : Date := 20280110
def t2030_01_10 : Date := 20300110

/-- Classification of statutory cross-references matching `blast_radius.py`. -/
inductive RefKind where
  | enablingIndledning
  | operativeBody
  | penalClause
  deriving BEq, DecidableEq, Repr

/-- Territorial jurisdiction within the Realm (Rigsfællesskabet):
    `dk` = metropolitan Denmark, `gl` = Greenland (`anordning`), `fo` = Faroe Islands (`anordning`). -/
inductive Jurisdiction where
  | dk
  | gl
  | fo
  deriving BEq, DecidableEq, Repr

/-- Exact identifier of a Danish statutory section/subsection (`accn`, `§ para`, `stk`).
    `stk = 0` denotes a whole-paragraph reference without a specific `stk.`. -/
structure SecId where
  accn : String
  para : String
  stk  : Nat
  deriving BEq, DecidableEq, Repr

/-- Paragraph-to-subsection subsumption: `parent` subsumes `child` iff they share the same
    `(accn, para)` and either `parent.stk = 0` (whole paragraph) or `parent.stk = child.stk`. -/
def SecId.subsumes (parent child : SecId) : Bool :=
  decide (parent.accn = child.accn) &&
    decide (parent.para = child.para) &&
    (decide (parent.stk = 0) || decide (parent.stk = child.stk))

theorem SecId.subsumes_refl (s : SecId) : s.subsumes s = true := by
  simp [SecId.subsumes]

theorem SecId.subsumes_whole_para (parent child : SecId)
    (hAccn : parent.accn = child.accn)
    (hPara : parent.para = child.para)
    (hWhole : parent.stk = 0) :
    parent.subsumes child = true := by
  simp [SecId.subsumes, hAccn, hPara, hWhole]

/-- Lifecycle record of one statutory subsection in the timeline. -/
structure SecEvent where
  sec             : SecId
  enactedIn       : String       -- e.g. "LOV nr. 712/2025 § 2, nr. 44"
  entersIntoForce : Date         -- YYYYMMDD when provision becomes operative
  repealedAt      : Option Date  -- `some d` if repealed effective on date `d`
  deriving BEq, DecidableEq, Repr

/-- Whether a single section lifecycle record is active at timestamp `t`. -/
def SecEvent.isActiveAt (s : SecEvent) (t : Date) : Bool :=
  decide (s.entersIntoForce ≤ t) &&
    match s.repealedAt with
    | none   => true
    | some r => decide (t < r)

/-- Whether a single section lifecycle record is repealed as of timestamp `t`. -/
def SecEvent.isRepealedAt (s : SecEvent) (t : Date) : Bool :=
  match s.repealedAt with
  | none   => false
  | some r => decide (r ≤ t)

/-- Directed citation dependency edge in the time-indexed statutory graph. -/
structure CitationEdge where
  sourceAccn             : String
  sourceSite             : String
  kind                   : RefKind
  target                 : SecId
  citationActiveFrom     : Date
  citationRepealedAt     : Option Date
  hasTransitionalSavings : Bool
  jurisdiction           : Jurisdiction := .dk
  deriving BEq, DecidableEq, Repr

/-- Whether a citation edge is active in the statutory text at timestamp `t`. -/
def CitationEdge.edgeActiveAt (e : CitationEdge) (t : Date) : Bool :=
  decide (e.citationActiveFrom ≤ t) &&
    match e.citationRepealedAt with
    | none   => true
    | some r => decide (t < r)

/-- Complete versioned statutory timeline ("Git for Danish Law" repository state). -/
structure LawTimeline where
  sections : List SecEvent
  edges    : List CitationEdge
  deriving BEq, DecidableEq, Repr

/-- Materialized statutory graph `LawState(t)` at timestamp `t`. -/
structure LawState where
  timestamp      : Date
  activeSections : List SecId
  activeEdges    : List CitationEdge
  deriving BEq, DecidableEq, Repr

/-- Compute whether section `sid` is active at timestamp `t` in timeline `tl`. -/
def LawTimeline.sectionActiveAt (tl : LawTimeline) (t : Date) (sid : SecId) : Bool :=
  tl.sections.any (fun s => decide (s.sec = sid) && s.isActiveAt t)

/-- Propositional specification of whether `sid` is repealed at `t` (has a repeal event
    effective on or before `t` and is no longer active at `t`). -/
def LawTimeline.sectionRepealedAt (tl : LawTimeline) (t : Date) (sid : SecId) : Prop :=
  (∃ s ∈ tl.sections, s.sec = sid ∧ s.isRepealedAt t = true) ∧
    tl.sectionActiveAt t sid = false

/-- Computable Boolean version of `sectionRepealedAt`. -/
def LawTimeline.sectionRepealedAtBool (tl : LawTimeline) (t : Date) (sid : SecId) : Bool :=
  tl.sections.any (fun s => decide (s.sec = sid) && s.isRepealedAt t) &&
    !tl.sectionActiveAt t sid

/-- Exact equivalence between `sectionRepealedAtBool` and `sectionRepealedAt`. -/
theorem sectionRepealedAtBool_eq_true_iff (tl : LawTimeline) (t : Date) (sid : SecId) :
    tl.sectionRepealedAtBool t sid = true ↔ tl.sectionRepealedAt t sid := by
  unfold LawTimeline.sectionRepealedAtBool LawTimeline.sectionRepealedAt
  simp [Bool.and_eq_true, List.any_eq_true]

/-- Materialize `LawState(t)` from a `LawTimeline`. -/
def LawTimeline.stateAt (tl : LawTimeline) (t : Date) : LawState :=
  { timestamp := t
    activeSections := (tl.sections.filter (fun s => s.isActiveAt t)).map (·.sec)
    activeEdges := tl.edges.filter (fun e => e.edgeActiveAt t) }

/-! ## Order-Preserving List Deduplication (Core Lean 4, Zero Mathlib) -/

def dedupGo [DecidableEq α] (seen : List α) : List α → List α
  | [] => []
  | x :: xs =>
    if x ∈ seen then dedupGo seen xs else x :: dedupGo (x :: seen) xs

/-- First-occurrence-preserving deduplication. -/
def dedup [DecidableEq α] (xs : List α) : List α :=
  dedupGo [] xs

theorem mem_dedupGo [DecidableEq α] (seen xs : List α) (y : α) :
    y ∈ dedupGo seen xs ↔ y ∈ xs ∧ y ∉ seen := by
  induction xs generalizing seen with
  | nil => simp [dedupGo]
  | cons x xs ih =>
    unfold dedupGo
    by_cases hx : x ∈ seen
    · simp only [hx, ↓reduceIte, ih]
      constructor
      · intro ⟨hMem, hNot⟩
        exact ⟨List.mem_cons_of_mem x hMem, hNot⟩
      · intro ⟨hMem, hNot⟩
        rcases List.mem_cons.mp hMem with rfl | hTail
        · exact absurd hx hNot
        · exact ⟨hTail, hNot⟩
    · simp only [hx, ↓reduceIte, List.mem_cons, ih]
      constructor
      · intro h
        rcases h with rfl | ⟨hTail, hNot⟩
        · exact ⟨Or.inl rfl, hx⟩
        · exact ⟨Or.inr hTail, fun hIn => hNot (Or.inr hIn)⟩
      · intro ⟨hMem, hNot⟩
        rcases hMem with rfl | hTail
        · exact Or.inl rfl
        · by_cases hyx : y = x
          · exact Or.inl hyx
          · exact Or.inr ⟨hTail, fun h => by
              rcases h with rfl | hIn
              · exact hyx rfl
              · exact hNot hIn⟩

theorem mem_dedup [DecidableEq α] (xs : List α) (y : α) :
    y ∈ dedup xs ↔ y ∈ xs := by
  unfold dedup
  rw [mem_dedupGo]
  simp

theorem nodup_dedupGo [DecidableEq α] (seen xs : List α) :
    (dedupGo seen xs).Nodup := by
  induction xs generalizing seen with
  | nil => simp [dedupGo]
  | cons x xs ih =>
    unfold dedupGo
    by_cases hx : x ∈ seen
    · simp only [hx, ↓reduceIte]
      exact ih seen
    · simp only [hx, ↓reduceIte, List.nodup_cons]
      refine ⟨?_, ih (x :: seen)⟩
      intro hMem
      have h := (mem_dedupGo (x :: seen) xs x).mp hMem
      exact h.2 (List.mem_cons_self)

theorem nodup_dedup [DecidableEq α] (xs : List α) :
    (dedup xs).Nodup :=
  nodup_dedupGo [] xs

/-! ## Part 1: Premature Penal Activation Invariants -/

/-- Boolean predicate detecting a premature penal activation at time `t`:
    a penal clause citation is active at `t`, while its target obligation is NOT active at `t`. -/
def isPrematurePenalAt (tl : LawTimeline) (t : Date) (e : CitationEdge) : Bool :=
  decide (e.kind = .penalClause) && e.edgeActiveAt t && !tl.sectionActiveAt t e.target

/-- All premature penal activations present in `LawState tl t`. -/
def prematurePenalFaults (tl : LawTimeline) (t : Date) : List CitationEdge :=
  tl.edges.filter (isPrematurePenalAt tl t)

/-- Soundness & completeness of `prematurePenalFaults` (Timeline Consistency Invariant).
    A timeline snapshot `LawState tl t` has zero premature penal faults if and only if
    every active penal citation at `t` targets a statutory subsection that is active at `t`. -/
theorem no_premature_penal_activation (tl : LawTimeline) (t : Date) :
    prematurePenalFaults tl t = [] ↔
      ∀ e ∈ tl.edges,
        e.kind = .penalClause →
        e.edgeActiveAt t = true →
        tl.sectionActiveAt t e.target = true := by
  constructor
  · intro hEmpty e he hKind hAct
    cases h : tl.sectionActiveAt t e.target with
    | true => rfl
    | false =>
      have hPred : isPrematurePenalAt tl t e = true := by
        simp [isPrematurePenalAt, hKind, hAct, h]
      have hMem : e ∈ prematurePenalFaults tl t :=
        List.mem_filter.mpr ⟨he, hPred⟩
      rw [hEmpty] at hMem
      exact nomatch hMem
  · intro hAll
    cases hList : prematurePenalFaults tl t with
    | nil => rfl
    | cons e rest =>
      have hMem : e ∈ prematurePenalFaults tl t := by rw [hList]; exact List.mem_cons_self
      have ⟨he, hPred⟩ := List.mem_filter.mp hMem
      simp [isPrematurePenalAt, Bool.and_eq_true] at hPred
      rcases hPred with ⟨⟨hKind, hAct⟩, hInactive⟩
      have hShouldBeActive := hAll e he hKind hAct
      rw [hInactive] at hShouldBeActive
      exact Bool.noConfusion hShouldBeActive

/-- Helper: if every lifecycle record for `sid` enters strictly after `t`, then `sid` is inactive at `t`. -/
theorem sectionActiveAt_false_of_all_future
    (tl : LawTimeline) (t : Date) (sid : SecId)
    (hFuture : ∀ s ∈ tl.sections, s.sec = sid → t < s.entersIntoForce) :
    tl.sectionActiveAt t sid = false := by
  unfold LawTimeline.sectionActiveAt
  rw [List.any_eq_false]
  intro s hs
  by_cases hEq : s.sec = sid
  · have hLt : t < s.entersIntoForce := hFuture s hs hEq
    have hNotLe : ¬ (s.entersIntoForce ≤ t) := Nat.not_le_of_gt hLt
    simp [SecEvent.isActiveAt, hEq, hNotLe]
  · simp [hEq]

/-- Formal detection theorem for staged entry-into-force:
    if a penal citation `e` is active at `t` while every lifecycle record for its target
    enters into force strictly after `t`, then `e` is guaranteed to be caught in
    `prematurePenalFaults tl t`. -/
theorem premature_penal_detected_before_target_entry
    (tl : LawTimeline) (t : Date) (e : CitationEdge)
    (he : e ∈ tl.edges)
    (hKind : e.kind = .penalClause)
    (hEdgeActive : e.edgeActiveAt t = true)
    (hTargetFuture : ∀ s ∈ tl.sections, s.sec = e.target → t < s.entersIntoForce) :
    e ∈ prematurePenalFaults tl t := by
  have hInactive := sectionActiveAt_false_of_all_future tl t e.target hTargetFuture
  exact List.mem_filter.mpr ⟨he, by simp [isPrematurePenalAt, hKind, hEdgeActive, hInactive]⟩

/-- Formal temporal resolution theorem:
    once timestamp `t` reaches a target obligation `s`'s `entersIntoForce` date
    (and before any repeal of `s`), `isPrematurePenalAt tl t e` becomes `false`. -/
theorem premature_penal_resolves_after_target_entry
    (tl : LawTimeline) (t : Date) (e : CitationEdge) (s : SecEvent)
    (hs : s ∈ tl.sections)
    (hSecEq : s.sec = e.target)
    (hEntered : s.entersIntoForce ≤ t)
    (hNotRepealed : ∀ r, s.repealedAt = some r → t < r) :
    isPrematurePenalAt tl t e = false := by
  have hSecAct : s.isActiveAt t = true := by
    unfold SecEvent.isActiveAt
    cases hRep : s.repealedAt with
    | none => simp [hEntered]
    | some r =>
      have hLt : t < r := hNotRepealed r hRep
      simp [hEntered, hLt]
  have hTlAct : tl.sectionActiveAt t e.target = true := by
    unfold LawTimeline.sectionActiveAt
    rw [List.any_eq_true]
    exact ⟨s, hs, by simp [hSecEq, hSecAct]⟩
  simp [isPrematurePenalAt, hTlAct]

/-! ## Part 2: Repeal-Guarded, Hierarchy-Aware, Territory-Aware Blast-Radius Engine -/

/-- Predicate specifying when a citation edge `e` is an active, unshielded metropolitan (`dk`)
    dependent on `target` (or any subsection subsumed by `target`) at time `t`. -/
def unshieldedDependentAt (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge) : Prop :=
  e ∈ tl.edges ∧
  target.subsumes e.target = true ∧
  e.edgeActiveAt t = true ∧
  e.hasTransitionalSavings = false ∧
  e.jurisdiction = .dk

/-- Computable repeal blast-radius query:
    returns `[]` whenever `target` is NOT repealed at `t`; otherwise returns all active,
    unshielded metropolitan (`dk`) citation edges whose target is subsumed by `target`
    (so repealing whole paragraph `§ X` with `stk = 0` captures citations to `§ X, stk. k`). -/
def blastRadiusAt (tl : LawTimeline) (t : Date) (target : SecId) : List CitationEdge :=
  if tl.sectionRepealedAtBool t target then
    tl.edges.filter (fun e =>
      target.subsumes e.target &&
        e.edgeActiveAt t &&
        !e.hasTransitionalSavings &&
        decide (e.jurisdiction = .dk))
  else
    []

/-- Distinct (kernel-deduplicated) citing instrument accession numbers returned by the
    repeal blast-radius query. -/
def blastRadiusInstruments (tl : LawTimeline) (t : Date) (target : SecId) : List String :=
  dedup ((blastRadiusAt tl t target).map (·.sourceAccn))

/-- If `target` is NOT repealed at `t`, `blastRadiusAt` is guaranteed empty. -/
theorem blast_radius_empty_when_not_repealed
    (tl : LawTimeline) (t : Date) (target : SecId)
    (hNotRep : tl.sectionRepealedAtBool t target = false) :
    blastRadiusAt tl t target = [] := by
  simp [blastRadiusAt, hNotRep]

/-- Active-section safety theorem: if `target` is still active at `t`, `blastRadiusAt` is
    mathematically guaranteed to return `[]` (eliminating false repeal hits on active law). -/
theorem blast_radius_empty_when_active
    (tl : LawTimeline) (t : Date) (target : SecId)
    (hActive : tl.sectionActiveAt t target = true) :
    blastRadiusAt tl t target = [] := by
  have hNotRep : tl.sectionRepealedAtBool t target = false := by
    simp [LawTimeline.sectionRepealedAtBool, hActive]
  exact blast_radius_empty_when_not_repealed tl t target hNotRep

/-- Exact equivalence between computable `blastRadiusAt` and the joint semantic condition
    `tl.sectionRepealedAt t target ∧ unshieldedDependentAt tl t target e`. -/
theorem blast_radius_iff (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge) :
    e ∈ blastRadiusAt tl t target ↔
      tl.sectionRepealedAt t target ∧ unshieldedDependentAt tl t target e := by
  unfold blastRadiusAt unshieldedDependentAt
  cases hRep : tl.sectionRepealedAtBool t target with
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte, List.not_mem_nil, false_iff, not_and]
    intro hSem
    have hTrue := (sectionRepealedAtBool_eq_true_iff tl t target).mpr hSem
    rw [hRep] at hTrue
    exact Bool.noConfusion hTrue
  | true =>
    have hSem : tl.sectionRepealedAt t target :=
      (sectionRepealedAtBool_eq_true_iff tl t target).mp hRep
    simp only [↓reduceIte, List.mem_filter, Bool.and_eq_true, Bool.not_eq_true',
      decide_eq_true_eq, hSem, true_and, and_assoc]

/-- Completeness of the blast-radius dependency engine:
    if `target` is repealed at time `t`, then EVERY active metropolitan citation edge depending
    on `target` (or any subsection of `target`) without a transitional savings rule is
    mathematically guaranteed to be captured in `blastRadiusAt tl t target`.
    (Genuinely uses `hRepealed`.) -/
theorem blast_radius_complete
    (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge)
    (hRepealed : tl.sectionRepealedAt t target)
    (hDep : unshieldedDependentAt tl t target e) :
    e ∈ blastRadiusAt tl t target :=
  (blast_radius_iff tl t target e).mpr ⟨hRepealed, hDep⟩

/-- Soundness of the blast-radius dependency engine:
    every edge returned by `blastRadiusAt tl t target` proves BOTH that `target` is repealed
    at `t` AND that `e` is an active, unshielded metropolitan dependent on `target`. -/
theorem blast_radius_sound
    (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge)
    (hMem : e ∈ blastRadiusAt tl t target) :
    tl.sectionRepealedAt t target ∧ unshieldedDependentAt tl t target e :=
  (blast_radius_iff tl t target e).mp hMem

/-- Deduplication guarantee: `blastRadiusInstruments` NEVER contains duplicate accession numbers. -/
theorem blast_radius_instruments_nodup (tl : LawTimeline) (t : Date) (target : SecId) :
    (blastRadiusInstruments tl t target).Nodup :=
  nodup_dedup _

/-- Instrument-level completeness: if `target` is repealed at `t` and metropolitan instrument
    `e.sourceAccn` has an active unshielded dependency `e` on `target` (or any subsection of
    `target`), then `e.sourceAccn` is guaranteed to appear in `blastRadiusInstruments tl t target`. -/
theorem blast_radius_instruments_complete
    (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge)
    (hRepealed : tl.sectionRepealedAt t target)
    (hDep : unshieldedDependentAt tl t target e) :
    e.sourceAccn ∈ blastRadiusInstruments tl t target := by
  unfold blastRadiusInstruments
  rw [mem_dedup]
  exact List.mem_map_of_mem (blast_radius_complete tl t target e hRepealed hDep)

/-- Transitional savings shield theorem: any edge protected by an explicit transitional
    savings clause (`hasTransitionalSavings = true`, e.g. `"forbliver i kraft"`) is excluded
    from the unshielded blast-radius set. -/
theorem transitional_savings_shields_edge
    (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge)
    (hSaved : e.hasTransitionalSavings = true) :
    e ∉ blastRadiusAt tl t target := by
  intro hMem
  have ⟨_, hDep⟩ := blast_radius_sound tl t target e hMem
  have hFalse := hDep.2.2.2.1
  rw [hSaved] at hFalse
  exact Bool.noConfusion hFalse

/-- Territorial jurisdiction exclusion theorem: Greenlandic (`gl`) and Faroese (`fo`)
    royal-decree orders (`anordning`) are excluded from metropolitan Danish repeal blast radii. -/
theorem territorial_order_excluded_from_metropolitan_blast_radius
    (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge)
    (hNonDk : e.jurisdiction ≠ .dk) :
    e ∉ blastRadiusAt tl t target := by
  intro hMem
  have ⟨_, hDep⟩ := blast_radius_sound tl t target e hMem
  exact hNonDk hDep.2.2.2.2

/-- State monotonicity helper: any edge in `blastRadiusAt tl t target` is also present in
    the materialized graph `(tl.stateAt t).activeEdges`. -/
theorem blast_radius_subset_state_active_edges
    (tl : LawTimeline) (t : Date) (target : SecId) (e : CitationEdge)
    (hMem : e ∈ blastRadiusAt tl t target) :
    e ∈ (tl.stateAt t).activeEdges := by
  have ⟨_, hDep⟩ := blast_radius_sound tl t target e hMem
  exact List.mem_filter.mpr ⟨hDep.1, hDep.2.2.1⟩

end DkTimeline
