import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20250030729

/-- Layer 1 structural paragraph BST for LBK nr 307 af 13/03/2025 (A20250030729). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 1, []⟩ .leaf) "1 a" ⟨.active, 2, []⟩ .leaf) "10" ⟨.active, 5, []⟩ (.node (.node .leaf "11" ⟨.repealed, 0, []⟩ .leaf) "12" ⟨.repealed, 0, []⟩ .leaf)) "13" ⟨.active, 2, []⟩ (.node (.node (.node .leaf "14" ⟨.active, 2, []⟩ .leaf) "15" ⟨.active, 2, []⟩ .leaf) "16" ⟨.active, 2, []⟩ (.node .leaf "17" ⟨.active, 3, []⟩ .leaf))) "18" ⟨.active, 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨.active, 4, []⟩ .leaf) "19 a" ⟨.active, 2, []⟩ .leaf) "2" ⟨.active, 3, []⟩ (.node .leaf "20" ⟨.active, 2, []⟩ .leaf)) "21" ⟨.repealed, 0, []⟩ (.node (.node (.node .leaf "22" ⟨.active, 1, []⟩ .leaf) "23" ⟨.active, 5, []⟩ .leaf) "24" ⟨.active, 2, []⟩ (.node .leaf "25" ⟨.active, 7, []⟩ .leaf)))) "26" ⟨.active, 7, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨.active, 4, []⟩ .leaf) "28" ⟨.active, 2, []⟩ .leaf) "29" ⟨.active, 1, []⟩ (.node (.node .leaf "29 a" ⟨.active, 3, []⟩ .leaf) "29 b" ⟨.active, 1, []⟩ .leaf)) "3" ⟨.active, 4, []⟩ (.node (.node (.node .leaf "30" ⟨.active, 4, []⟩ .leaf) "31" ⟨.active, 1, []⟩ .leaf) "32" ⟨.active, 3, []⟩ (.node .leaf "33" ⟨.active, 1, []⟩ .leaf))) "4" ⟨.active, 6, []⟩ (.node (.node (.node (.node .leaf "5" ⟨.active, 7, []⟩ .leaf) "5 a" ⟨.active, 8, []⟩ .leaf) "5 b" ⟨.active, 2, []⟩ (.node .leaf "6" ⟨.active, 1, []⟩ .leaf)) "6 a" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "6 b" ⟨.active, 4, []⟩ .leaf) "7" ⟨.active, 3, []⟩ .leaf) "8" ⟨.active, 3, []⟩ (.node .leaf "9" ⟨.active, 3, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 2283 af 29/12/2020 -> LBK nr 307 af 13/03/2025 § 19, stk. 6: stk exceeds maxStk in BST. --/
theorem fault_0_B20200228305_check :
    checkOnePara paras "B20200228305 Indledning (I medfør af)" "A20250030729 " "19" 6 =
    some ⟨"B20200228305 Indledning (I medfør af)", "A20250030729 § 19, stk. 6", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20200228305_stk_oob :
    ∃ info, paras.mem "19" info ∧ info.status = ParaStatus.active ∧ 6 > 0 ∧ info.maxStk > 0 ∧ 6 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20200228305_check rfl

end DkHjemmel.Acts.Act_A20250030729
