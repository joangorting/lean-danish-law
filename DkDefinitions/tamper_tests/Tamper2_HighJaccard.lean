import DkDefinitions.DefAtlasCert
open DefAtlasCert

/-- Negative kernel tamper test 2: a pair with Jaccard = 16/100 (> 15%) MUST fail `hasLowJaccard`. -/
private def highJaccardPair : AuditPair := {
  id := 100, term := "test", accnA := "A20250000130", accnB := "A20250000230",
  realmA := "DK", realmB := "DK",
  ressortA := "Erhvervsministeriet", ressortB := "Justitsministeriet",
  docCount := 10, ressortCount := 3, sharedTokens := 16, unionTokens := 100,
  isRealDivergence := true, isOverlappingBoundary := true
}

theorem tamper_high_jaccard_must_fail : hasLowJaccard highJaccardPair = true := by
  decide
