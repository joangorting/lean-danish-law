import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20240015129

/-- Layer 1 structural paragraph BST for LBK nr 151 af 08/02/2024 (A20240015129). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 1, []⟩ .leaf) "10" ⟨.active, 1, []⟩ .leaf) "11" ⟨.active, 2, []⟩ (.node .leaf "12" ⟨.active, 2, []⟩ .leaf)) "13" ⟨.active, 6, []⟩ (.node (.node (.node .leaf "14" ⟨.active, 5, []⟩ .leaf) "15" ⟨.active, 1, []⟩ .leaf) "16" ⟨.active, 1, []⟩ (.node .leaf "17" ⟨.repealed, 0, []⟩ .leaf))) "18" ⟨.repealed, 0, []⟩ (.node (.node (.node (.node .leaf "19" ⟨.repealed, 0, []⟩ .leaf) "2" ⟨.active, 2, []⟩ .leaf) "20" ⟨.active, 3, []⟩ (.node .leaf "21" ⟨.active, 2, []⟩ .leaf)) "22" ⟨.active, 1, []⟩ (.node (.node .leaf "23" ⟨.active, 6, []⟩ .leaf) "24" ⟨.active, 1, []⟩ (.node .leaf "25" ⟨.active, 2, []⟩ .leaf)))) "26" ⟨.active, 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨.active, 1, []⟩ .leaf) "28" ⟨.active, 4, []⟩ .leaf) "29" ⟨.active, 1, []⟩ (.node .leaf "3" ⟨.active, 5, []⟩ .leaf)) "30" ⟨.active, 1, []⟩ (.node (.node .leaf "31" ⟨.active, 1, []⟩ .leaf) "32" ⟨.active, 4, []⟩ (.node .leaf "33" ⟨.active, 1, []⟩ .leaf))) "34" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨.active, 1, []⟩ .leaf) "36" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 1, []⟩ (.node .leaf "5" ⟨.active, 4, []⟩ .leaf)) "6" ⟨.active, 6, []⟩ (.node (.node .leaf "7" ⟨.active, 3, []⟩ .leaf) "8" ⟨.active, 6, []⟩ (.node .leaf "9" ⟨.active, 2, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 725 af 24/06/2011 -> LBK nr 151 af 08/02/2024 § 18: repealed placeholder in BST. --/
theorem fault_0_B20110072505_check :
    checkOnePara paras "B20110072505 Indledning (I medfør af)" "A20240015129 " "18" 0 =
    some ⟨"B20110072505 Indledning (I medfør af)", "A20240015129 § 18", "repealed_para"⟩ := by
  decide +kernel

theorem fault_0_B20110072505_repealed : ∃ info, paras.mem "18" info ∧ info.status = ParaStatus.repealed :=
  checkOnePara_repealed_sound fault_0_B20110072505_check rfl

end DkHjemmel.Acts.Act_A20240015129
