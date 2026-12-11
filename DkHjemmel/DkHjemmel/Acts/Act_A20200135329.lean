import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20200135329

/-- Layer 1 structural paragraph BST for LBK nr 1353 af 02/09/2020 (A20200135329). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 2, []⟩ .leaf) "10" ⟨.active, 5, []⟩ .leaf) "11" ⟨.active, 1, []⟩ (.node .leaf "12" ⟨.active, 3, []⟩ .leaf)) "13" ⟨.active, 3, []⟩ (.node (.node .leaf "14" ⟨.active, 1, []⟩ .leaf) "15" ⟨.active, 5, []⟩ (.node .leaf "16" ⟨.active, 1, []⟩ .leaf))) "17" ⟨.repealed, 0, []⟩ (.node (.node (.node .leaf "17 a" ⟨.repealed, 0, []⟩ .leaf) "18" ⟨.active, 1, []⟩ (.node .leaf "19" ⟨.active, 4, []⟩ .leaf)) "2" ⟨.active, 7, []⟩ (.node (.node .leaf "20" ⟨.active, 1, []⟩ .leaf) "21" ⟨.repealed, 0, []⟩ (.node .leaf "22" ⟨.repealed, 0, []⟩ .leaf)))) "22 a" ⟨.repealed, 0, []⟩ (.node (.node (.node (.node .leaf "23" ⟨.active, 4, []⟩ .leaf) "24" ⟨.active, 1, []⟩ (.node .leaf "3" ⟨.active, 1, []⟩ .leaf)) "4" ⟨.active, 1, []⟩ (.node (.node .leaf "5" ⟨.active, 5, []⟩ .leaf) "6" ⟨.active, 2, []⟩ (.node .leaf "7" ⟨.active, 10, []⟩ .leaf))) "7 a" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "7 b" ⟨.active, 5, []⟩ .leaf) "8" ⟨.active, 1, []⟩ (.node .leaf "9" ⟨.active, 12, []⟩ .leaf)) "9 a" ⟨.active, 6, []⟩ (.node (.node .leaf "9 b" ⟨.active, 6, []⟩ .leaf) "9 c" ⟨.active, 11, []⟩ (.node .leaf "9 d" ⟨.active, 4, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 688 af 19/08/2002 -> LBK nr 1353 af 02/09/2020 § 9, stk. 15: stk exceeds maxStk in BST. --/
theorem fault_0_B20020068805_check :
    checkOnePara paras "B20020068805 Indledning (I medfør af)" "A20200135329 " "9" 15 =
    some ⟨"B20020068805 Indledning (I medfør af)", "A20200135329 § 9, stk. 15", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20020068805_stk_oob :
    ∃ info, paras.mem "9" info ∧ info.status = ParaStatus.active ∧ 15 > 0 ∧ info.maxStk > 0 ∧ 15 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20020068805_check rfl

/-- BEK nr 1462 af 15/12/2010 -> LBK nr 1353 af 02/09/2020 § 5, stk. 6: stk exceeds maxStk in BST. --/
theorem fault_1_B20100146205_check :
    checkOnePara paras "B20100146205 Indledning (I medfør af)" "A20200135329 " "5" 6 =
    some ⟨"B20100146205 Indledning (I medfør af)", "A20200135329 § 5, stk. 6", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_1_B20100146205_stk_oob :
    ∃ info, paras.mem "5" info ∧ info.status = ParaStatus.active ∧ 6 > 0 ∧ info.maxStk > 0 ∧ 6 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_1_B20100146205_check rfl

/-- BEK nr 1462 af 15/12/2010 -> LBK nr 1353 af 02/09/2020 § 9 d, stk. 5: stk exceeds maxStk in BST. --/
theorem fault_2_B20100146205_check :
    checkOnePara paras "B20100146205 Indledning (I medfør af)" "A20200135329 " "9 d" 5 =
    some ⟨"B20100146205 Indledning (I medfør af)", "A20200135329 § 9 d, stk. 5", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_2_B20100146205_stk_oob :
    ∃ info, paras.mem "9 d" info ∧ info.status = ParaStatus.active ∧ 5 > 0 ∧ info.maxStk > 0 ∧ 5 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_2_B20100146205_check rfl

end DkHjemmel.Acts.Act_A20200135329
