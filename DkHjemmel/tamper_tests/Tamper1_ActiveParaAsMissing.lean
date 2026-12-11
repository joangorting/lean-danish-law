import DkHjemmel.Acts.Act_A20260089629
open DkHjemmel

/-- Negative kernel tamper test 1: claiming active § 1 of sundhedsloven is missing MUST fail. -/
theorem tamper_active_as_missing :
    checkOnePara DkHjemmel.Acts.Act_A20260089629.paras "tamper" "A20260089629 " "1" 0 =
    some ⟨"tamper", "A20260089629 § 1", "missing_para"⟩ := by
  decide
