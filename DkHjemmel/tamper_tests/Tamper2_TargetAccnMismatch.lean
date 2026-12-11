import DkHjemmel.Basic
open DkHjemmel

/-- Negative kernel tamper test 2 (Astra #3): `checkExtParaRefsTo` MUST reject a reference
    whose `targetAccn` ("ACT_B") does not match `target.accn` ("ACT_A"). -/
private def mockActA : Law := {
  accn := "ACT_A"
  eli := "/eli/lta/2026/1"
  docType := "LBKH"
  title := "Mock Act A"
  popularTitle := "Mock A"
  paras := .node .leaf "1" ⟨.active, 3, []⟩ .leaf
}

theorem tamper_wrong_target_accn_must_fail :
    checkExtParaRefsTo mockActA [⟨"Indledning", "ACT_B", "1", 1⟩] = [] := by
  decide
