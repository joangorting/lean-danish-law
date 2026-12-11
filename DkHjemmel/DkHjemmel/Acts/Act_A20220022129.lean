import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20220022129

/-- Layer 1 structural paragraph BST for LBK nr 221 af 11/02/2022 (A20220022129). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 3, []⟩ .leaf) "10" ⟨.active, 1, []⟩ (.node .leaf "11" ⟨.active, 1, []⟩ .leaf)) "12" ⟨.active, 1, []⟩ (.node (.node .leaf "13" ⟨.active, 1, []⟩ .leaf) "14" ⟨.active, 5, []⟩ .leaf)) "15" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "16" ⟨.active, 4, []⟩ .leaf) "17" ⟨.active, 9, []⟩ .leaf) "17 a" ⟨.active, 3, []⟩ (.node (.node .leaf "17 b" ⟨.active, 2, []⟩ .leaf) "18" ⟨.active, 1, []⟩ .leaf))) "19" ⟨.active, 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨.active, 4, []⟩ .leaf) "20" ⟨.active, 5, []⟩ .leaf) "20 a" ⟨.active, 3, []⟩ (.node (.node .leaf "20 b" ⟨.active, 1, []⟩ .leaf) "21" ⟨.active, 7, []⟩ .leaf)) "22" ⟨.active, 6, []⟩ (.node (.node (.node .leaf "23" ⟨.active, 1, []⟩ .leaf) "24" ⟨.active, 4, []⟩ .leaf) "25" ⟨.active, 1, []⟩ (.node (.node .leaf "26" ⟨.active, 3, []⟩ .leaf) "27" ⟨.active, 5, []⟩ .leaf)))) "27 a" ⟨.active, 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨.active, 1, []⟩ .leaf) "29" ⟨.active, 3, []⟩ (.node .leaf "29 a" ⟨.active, 6, []⟩ .leaf)) "29 b" ⟨.active, 2, []⟩ (.node (.node .leaf "29 c" ⟨.active, 2, []⟩ .leaf) "29 d" ⟨.active, 2, []⟩ .leaf)) "29 e" ⟨.active, 7, []⟩ (.node (.node (.node .leaf "3" ⟨.active, 3, []⟩ .leaf) "30" ⟨.active, 1, []⟩ .leaf) "31" ⟨.active, 2, []⟩ (.node (.node .leaf "31 a" ⟨.active, 3, []⟩ .leaf) "31 b" ⟨.active, 4, []⟩ .leaf))) "32" ⟨.active, 12, []⟩ (.node (.node (.node (.node .leaf "33" ⟨.active, 1, []⟩ .leaf) "34" ⟨.active, 4, []⟩ .leaf) "35" ⟨.active, 1, []⟩ (.node (.node .leaf "36" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 5, []⟩ .leaf)) "5" ⟨.active, 2, []⟩ (.node (.node (.node .leaf "6" ⟨.active, 1, []⟩ .leaf) "7" ⟨.active, 2, []⟩ .leaf) "8" ⟨.active, 4, []⟩ (.node (.node .leaf "8 a" ⟨.active, 1, []⟩ .leaf) "9" ⟨.active, 2, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 1512 af 08/12/2016 -> LBK nr 221 af 11/02/2022 § 1, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_0_B20160151205_check :
    checkOnePara paras "B20160151205 Indledning (I medfør af)" "A20220022129 " "1" 4 =
    some ⟨"B20160151205 Indledning (I medfør af)", "A20220022129 § 1, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20160151205_stk_oob :
    ∃ info, paras.mem "1" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20160151205_check rfl

end DkHjemmel.Acts.Act_A20220022129
