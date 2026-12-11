import DkHjemmel.Acts.Act_A20240015129
open DkHjemmel

/-- Negative kernel tamper test 3: claiming active § 1 of postloven is repealed MUST fail. -/
theorem tamper_active_as_repealed :
    checkOnePara DkHjemmel.Acts.Act_A20240015129.paras "tamper" "A20240015129 " "1" 0 =
    some ⟨"tamper", "A20240015129 § 1", "repealed_para"⟩ := by
  decide
