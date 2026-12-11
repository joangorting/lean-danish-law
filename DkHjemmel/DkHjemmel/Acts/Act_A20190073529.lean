import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20190073529

/-- Layer 1 structural paragraph BST for LBK nr 735 af 05/07/2019 (A20190073529). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 1, []⟩ .leaf) "10" ⟨.active, 1, []⟩ (.node .leaf "11" ⟨.repealed, 0, []⟩ .leaf)) "12" ⟨.repealed, 0, []⟩ (.node (.node .leaf "13" ⟨.active, 1, []⟩ .leaf) "14" ⟨.repealed, 0, []⟩ (.node .leaf "15" ⟨.active, 3, []⟩ .leaf))) "16" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "17" ⟨.active, 6, []⟩ .leaf) "17 a" ⟨.active, 9, []⟩ (.node .leaf "17 b" ⟨.active, 1, []⟩ .leaf)) "17 c" ⟨.active, 1, []⟩ (.node (.node .leaf "17 d" ⟨.active, 3, []⟩ .leaf) "18" ⟨.active, 2, []⟩ .leaf))) "19" ⟨.active, 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨.active, 1, []⟩ .leaf) "20" ⟨.active, 2, []⟩ (.node .leaf "21" ⟨.active, 4, []⟩ .leaf)) "22" ⟨.active, 4, []⟩ (.node (.node .leaf "23" ⟨.active, 2, []⟩ .leaf) "24" ⟨.active, 1, []⟩ (.node .leaf "25" ⟨.active, 1, []⟩ .leaf))) "3" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "4" ⟨.active, 1, []⟩ .leaf) "5" ⟨.active, 4, []⟩ (.node .leaf "6" ⟨.active, 2, []⟩ .leaf)) "7" ⟨.active, 5, []⟩ (.node (.node .leaf "8" ⟨.repealed, 0, []⟩ .leaf) "9" ⟨.active, 1, []⟩ .leaf))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 1427 af 11/12/2007 -> LBK nr 735 af 05/07/2019 § 8: repealed placeholder in BST. --/
theorem fault_0_B20070142705_check :
    checkOnePara paras "B20070142705 Indledning (I medfør af)" "A20190073529 " "8" 6 =
    some ⟨"B20070142705 Indledning (I medfør af)", "A20190073529 § 8", "repealed_para"⟩ := by
  decide +kernel

theorem fault_0_B20070142705_repealed : ∃ info, paras.mem "8" info ∧ info.status = ParaStatus.repealed :=
  checkOnePara_repealed_sound fault_0_B20070142705_check rfl

end DkHjemmel.Acts.Act_A20190073529
