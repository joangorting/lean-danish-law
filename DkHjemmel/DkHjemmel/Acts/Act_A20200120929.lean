import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20200120929

/-- Layer 1 structural paragraph BST for LBK nr 1209 af 13/08/2020 (A20200120929). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 4, []⟩ .leaf) "10" ⟨.active, 3, []⟩ .leaf) "11" ⟨.active, 2, []⟩ (.node (.node .leaf "12" ⟨.active, 5, []⟩ .leaf) "13" ⟨.repealed, 0, []⟩ .leaf)) "14" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "15" ⟨.active, 1, []⟩ .leaf) "16" ⟨.active, 1, []⟩ .leaf) "17" ⟨.active, 1, []⟩ (.node .leaf "18" ⟨.active, 1, []⟩ .leaf))) "19" ⟨.active, 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨.active, 1, []⟩ .leaf) "20" ⟨.active, 1, []⟩ .leaf) "21" ⟨.active, 2, []⟩ (.node .leaf "22" ⟨.active, 1, []⟩ .leaf)) "23" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "24" ⟨.active, 2, []⟩ .leaf) "25" ⟨.active, 1, []⟩ .leaf) "26" ⟨.active, 4, []⟩ (.node .leaf "27" ⟨.active, 1, []⟩ .leaf)))) "28" ⟨.active, 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨.active, 2, []⟩ .leaf) "3" ⟨.active, 1, []⟩ .leaf) "30" ⟨.active, 7, []⟩ (.node .leaf "31" ⟨.active, 1, []⟩ .leaf)) "32" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "33" ⟨.active, 4, []⟩ .leaf) "34" ⟨.active, 2, []⟩ .leaf) "35" ⟨.active, 7, []⟩ (.node .leaf "36" ⟨.active, 1, []⟩ .leaf))) "37" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨.active, 1, []⟩ .leaf) "39" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 1, []⟩ (.node .leaf "40" ⟨.active, 1, []⟩ .leaf)) "5" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "6" ⟨.active, 2, []⟩ .leaf) "7" ⟨.repealed, 0, []⟩ .leaf) "8" ⟨.active, 1, []⟩ (.node .leaf "9" ⟨.active, 1, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 1139 af 05/12/2011 -> LBK nr 1209 af 13/08/2020 § 13: repealed placeholder in BST. --/
theorem fault_0_B20110113905_check :
    checkOnePara paras "B20110113905 Indledning (I medfør af)" "A20200120929 " "13" 5 =
    some ⟨"B20110113905 Indledning (I medfør af)", "A20200120929 § 13", "repealed_para"⟩ := by
  decide +kernel

theorem fault_0_B20110113905_repealed : ∃ info, paras.mem "13" info ∧ info.status = ParaStatus.repealed :=
  checkOnePara_repealed_sound fault_0_B20110113905_check rfl

end DkHjemmel.Acts.Act_A20200120929
