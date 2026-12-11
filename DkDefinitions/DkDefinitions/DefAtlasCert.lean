/-
  DefAtlasCert.lean — Isolated Core Lean 4 (zero Mathlib, pure kernel-checked proofs)
  Phase C hardened kernel certificate for Track 10 (Nationalt Definitionsatlas).

  Epistemic boundary:
    This module kernel-checks (`decide +kernel`) ONLY the structural predicates,
    DK-only realm check, integer Jaccard inequality (<= 15/100), term distinctness,
    and Fast Falsifier threshold aggregation (>= 5) over the 25 audited rows copied
    from `hand_check_25.json`. Byte-for-byte sync between `hand_check_25.json` and
    this file — as well as raw-XML quote verification and token recomputation — is
    enforced by `verify_track10_definitionsatlas.py`.
-/

namespace DefAtlasCert

structure AuditPair where
  id : Nat
  term : String
  accnA : String
  accnB : String
  realmA : String
  realmB : String
  ressortA : String
  ressortB : String
  docCount : Nat
  ressortCount : Nat
  sharedTokens : Nat
  unionTokens : Nat
  isRealDivergence : Bool
  isOverlappingBoundary : Bool
deriving Repr, DecidableEq

/-- Exact integer-arithmetic check that Jaccard = shared / union <= 15 / 100 and union > 0. -/
def hasLowJaccard (p : AuditPair) : Bool :=
  (p.unionTokens > 0) && (100 * p.sharedTokens ≤ 15 * p.unionTokens)

/-- Both statutes must be within the Denmark ('DK') territorial realm (no DK <-> GL/FO collisions). -/
def isDkOnlyPair (p : AuditPair) : Bool :=
  (p.realmA == "DK") && (p.realmB == "DK")

/-- Cross-ressort, DK-only, and distinct-statute structural check. -/
def isCrossRessortDistinctDocs (p : AuditPair) : Bool :=
  isDkOnlyPair p && (p.ressortA != p.ressortB) && (p.accnA != p.accnB) && (p.ressortCount ≥ 2)

/-- High-frequency (>= 5 active DK substantive docs) real divergent cross-ressort term. -/
def passesHighFreqReal (p : AuditPair) : Bool :=
  p.isRealDivergence && (p.docCount ≥ 5) && isCrossRessortDistinctDocs p && hasLowJaccard p

/-- Strictest subset: overlapping legal-boundary divergence with >= 5 active DK substantive docs. -/
def passesStrictBoundary (p : AuditPair) : Bool :=
  p.isOverlappingBoundary && passesHighFreqReal p

/-- Pairwise distinctness of a list of strings (decidable). -/
def allDistinct : List String → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && allDistinct xs

/-- General arithmetic soundness: Jaccard <= 15% with non-empty union implies strict non-equality. -/
theorem low_jaccard_implies_strict_subset (inter union : Nat)
    (hu : union > 0) (hle : 100 * inter ≤ 15 * union) :
    inter < union := by
  omega

/-- General arithmetic soundness: 100 * inter <= 15 * union implies 20 * inter <= 3 * union. -/
theorem low_jaccard_reduced_ratio (inter union : Nat)
    (hle : 100 * inter ≤ 15 * union) :
    20 * inter ≤ 3 * union := by
  omega

def handCheck25 : List AuditPair := [
  { id := 1, term := "virksomhed", accnA := "A20260063929", accnB := "A20250025830", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Klima-, Energi- og Forsyningsministeriet", docCount := 42, ressortCount := 9, sharedTokens := 0, unionTokens := 37, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 2, term := "operatør", accnA := "A20260079429", accnB := "A20230176730", realmA := "DK", realmB := "DK", ressortA := "Beskæftigelses- og Ligestillingsministeriet", ressortB := "Klima-, Energi- og Forsyningsministeriet", docCount := 26, ressortCount := 8, sharedTokens := 0, unionTokens := 36, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 3, term := "kompetent myndighed", accnA := "A20260068129", accnB := "A20150187130", realmA := "DK", realmB := "DK", ressortA := "Beskæftigelses- og Ligestillingsministeriet", ressortB := "Forsknings-, Uddannelses- og Digitaliseringsministeriet", docCount := 17, ressortCount := 8, sharedTokens := 0, unionTokens := 44, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 4, term := "ansøger", accnA := "A20150068630", accnB := "A20250011629", realmA := "DK", realmB := "DK", ressortA := "By-, Land- og Transportministeriet", ressortB := "Erhvervsministeriet", docCount := 16, ressortCount := 7, sharedTokens := 0, unionTokens := 26, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 5, term := "behandling", accnA := "A20170041030", accnB := "B20190035905", realmA := "DK", realmB := "DK", ressortA := "Justitsministeriet", ressortB := "Sundheds- og Kirkeministeriet", docCount := 11, ressortCount := 6, sharedTokens := 0, unionTokens := 24, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 6, term := "bruger", accnA := "A20260046329", accnB := "A20160032130", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Kulturministeriet", docCount := 14, ressortCount := 6, sharedTokens := 1, unionTokens := 22, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 7, term := "anlæg", accnA := "B20190080505", accnB := "B20160037205", realmA := "DK", realmB := "DK", ressortA := "Klima-, Energi- og Forsyningsministeriet", ressortB := "Miljøministeriet", docCount := 11, ressortCount := 5, sharedTokens := 0, unionTokens := 40, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 8, term := "hændelse", accnA := "A20250025830", accnB := "A20240126829", realmA := "DK", realmB := "DK", ressortA := "Klima-, Energi- og Forsyningsministeriet", ressortB := "Sundheds- og Kirkeministeriet", docCount := 11, ressortCount := 6, sharedTokens := 0, unionTokens := 44, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 9, term := "risiko", accnA := "A20220095829", accnB := "A20250043430", realmA := "DK", realmB := "DK", ressortA := "Forsknings-, Uddannelses- og Digitaliseringsministeriet", ressortB := "Ministeriet for Samfundssikkerhed og Beredskab", docCount := 12, ressortCount := 6, sharedTokens := 1, unionTokens := 20, isRealDivergence := false, isOverlappingBoundary := false },
  { id := 10, term := "distributør", accnA := "A20220095829", accnB := "A20240116629", realmA := "DK", realmB := "DK", ressortA := "Forsknings-, Uddannelses- og Digitaliseringsministeriet", ressortB := "Sundheds- og Kirkeministeriet", docCount := 22, ressortCount := 7, sharedTokens := 3, unionTokens := 24, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 11, term := "erhvervsdrivende", accnA := "A20230040630", accnB := "A20260120230", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Justitsministeriet", docCount := 19, ressortCount := 6, sharedTokens := 0, unionTokens := 30, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 12, term := "kriseramt virksomhed", accnA := "B20220034705", accnB := "B20260086205", realmA := "DK", realmB := "DK", ressortA := "Klima-, Energi- og Forsyningsministeriet", ressortB := "Ministeriet for Natur og Dyrevelfærd", docCount := 16, ressortCount := 5, sharedTokens := 2, unionTokens := 77, isRealDivergence := false, isOverlappingBoundary := false },
  { id := 13, term := "markedsføring", accnA := "A20260046829", accnB := "A20170000929", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Ministeriet for Fødevarer, Landbrug og Fiskeri", docCount := 11, ressortCount := 5, sharedTokens := 0, unionTokens := 43, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 14, term := "skib", accnA := "A20250077629", accnB := "B20260059305", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Skatte- og Vækstministeriet", docCount := 12, ressortCount := 5, sharedTokens := 0, unionTokens := 30, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 15, term := "koncern", accnA := "B20200115805", accnB := "A20250108929", realmA := "DK", realmB := "DK", ressortA := "Kulturministeriet", ressortB := "Skatte- og Vækstministeriet", docCount := 10, ressortCount := 4, sharedTokens := 0, unionTokens := 43, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 16, term := "importør", accnA := "A20220095829", accnB := "A20240116629", realmA := "DK", realmB := "DK", ressortA := "Forsknings-, Uddannelses- og Digitaliseringsministeriet", ressortB := "Sundheds- og Kirkeministeriet", docCount := 20, ressortCount := 7, sharedTokens := 3, unionTokens := 24, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 17, term := "enhed", accnA := "B19830032805", accnB := "A20250043430", realmA := "DK", realmB := "DK", ressortA := "Miljøministeriet", ressortB := "Ministeriet for Samfundssikkerhed og Beredskab", docCount := 5, ressortCount := 5, sharedTokens := 0, unionTokens := 35, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 18, term := "certifikat", accnA := "B20220143305", accnB := "B20180128505", realmA := "DK", realmB := "DK", ressortA := "Ministeriet for Fødevarer, Landbrug og Fiskeri", ressortB := "Ministeriet for Natur og Dyrevelfærd", docCount := 7, ressortCount := 4, sharedTokens := 0, unionTokens := 55, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 19, term := "smv", accnA := "B20210200705", accnB := "B20160100605", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Ministeriet for Fødevarer, Landbrug og Fiskeri", docCount := 11, ressortCount := 5, sharedTokens := 0, unionTokens := 30, isRealDivergence := false, isOverlappingBoundary := false },
  { id := 20, term := "projekt", accnA := "B20230097505", accnB := "B20260021305", realmA := "DK", realmB := "DK", ressortA := "By-, Land- og Transportministeriet", ressortB := "Klima-, Energi- og Forsyningsministeriet", docCount := 7, ressortCount := 4, sharedTokens := 0, unionTokens := 30, isRealDivergence := true, isOverlappingBoundary := false },
  { id := 21, term := "husstand", accnA := "B20240162905", accnB := "B20230174805", realmA := "DK", realmB := "DK", ressortA := "By-, Land- og Transportministeriet", ressortB := "Erhvervsministeriet", docCount := 14, ressortCount := 3, sharedTokens := 0, unionTokens := 40, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 22, term := "nærtstående", accnA := "A20240116229", accnB := "B20240079105", realmA := "DK", realmB := "DK", ressortA := "Justitsministeriet", ressortB := "Klima-, Energi- og Forsyningsministeriet", docCount := 4, ressortCount := 2, sharedTokens := 3, unionTokens := 53, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 23, term := "forbruger", accnA := "A20190081729", accnB := "A20250128629", realmA := "DK", realmB := "DK", ressortA := "Justitsministeriet", ressortB := "Klima-, Energi- og Forsyningsministeriet", docCount := 25, ressortCount := 3, sharedTokens := 0, unionTokens := 14, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 24, term := "produkt", accnA := "A20190008929", accnB := "A20260120230", realmA := "DK", realmB := "DK", ressortA := "Erhvervsministeriet", ressortB := "Justitsministeriet", docCount := 5, ressortCount := 3, sharedTokens := 0, unionTokens := 31, isRealDivergence := true, isOverlappingBoundary := true },
  { id := 25, term := "ejendom", accnA := "A20220034130", accnB := "B20250052305", realmA := "DK", realmB := "DK", ressortA := "Social- og Boligministeriet", ressortB := "Ministeriet for Fødevarer, Landbrug og Fiskeri", docCount := 7, ressortCount := 3, sharedTokens := 1, unionTokens := 27, isRealDivergence := true, isOverlappingBoundary := true }
]

theorem hand_check_length_25 : handCheck25.length = 25 := by
  decide +kernel

theorem all_25_terms_distinct : allDistinct (handCheck25.map AuditPair.term) = true := by
  decide +kernel

theorem all_25_pairs_dk_only : handCheck25.all isDkOnlyPair = true := by
  decide +kernel

theorem all_25_pairs_cross_ressort : handCheck25.all isCrossRessortDistinctDocs = true := by
  decide +kernel

theorem all_25_pairs_low_jaccard : handCheck25.all hasLowJaccard = true := by
  decide +kernel

theorem real_divergent_count_eq :
    (handCheck25.filter (fun p => p.isRealDivergence && isCrossRessortDistinctDocs p && hasLowJaccard p)).length = 22 := by
  decide +kernel

theorem high_freq_real_divergent_count_eq :
    (handCheck25.filter passesHighFreqReal).length = 21 := by
  decide +kernel

theorem strict_boundary_high_freq_count_eq :
    (handCheck25.filter passesStrictBoundary).length = 12 := by
  decide +kernel

/-- Main Fast Falsifier theorem: >= 5 hand-verified active DK high-frequency divergent terms across >= 2 ressorter. -/
theorem fast_falsifier_passes :
    (handCheck25.filter passesHighFreqReal).length ≥ 5 := by
  decide +kernel

/-- Even under the strictest overlapping-boundary-only criterion, the fast falsifier passes (>= 5). -/
theorem fast_falsifier_passes_strict_boundary :
    (handCheck25.filter passesStrictBoundary).length ≥ 5 := by
  decide +kernel

end DefAtlasCert
