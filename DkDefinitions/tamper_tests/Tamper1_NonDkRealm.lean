import DkDefinitions.DefAtlasCert
open DefAtlasCert

/-- Negative kernel tamper test 1: a pair with a GL-realm statute MUST fail `isDkOnlyPair`. -/
private def glContaminatedPair : AuditPair := {
  id := 99, term := "anlæg", accnA := "A20250000130", accnB := "A20160062130",
  realmA := "DK", realmB := "GL",
  ressortA := "Miljøministeriet", ressortB := "Klima-, Energi- og Forsyningsministeriet",
  docCount := 10, ressortCount := 5, sharedTokens := 0, unionTokens := 20,
  isRealDivergence := true, isOverlappingBoundary := true
}

theorem tamper_gl_pair_must_fail : isDkOnlyPair glContaminatedPair = true := by
  decide
