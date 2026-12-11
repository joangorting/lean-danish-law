import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20190079729

/-- Layer 1 structural paragraph BST for LBK nr 797 af 06/08/2019 (A20190079729). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 4, []⟩ .leaf) "1 a" ⟨.active, 7, []⟩ .leaf) "10" ⟨.active, 1, []⟩ (.node (.node .leaf "11" ⟨.active, 1, []⟩ .leaf) "2" ⟨.active, 4, []⟩ .leaf)) "3" ⟨.active, 7, []⟩ (.node (.node (.node .leaf "3 a" ⟨.repealed, 0, []⟩ .leaf) "3 b" ⟨.repealed, 0, []⟩ .leaf) "3 c" ⟨.repealed, 0, []⟩ (.node .leaf "3 d" ⟨.repealed, 0, []⟩ .leaf))) "3 e" ⟨.repealed, 0, []⟩ (.node (.node (.node (.node .leaf "3 f" ⟨.repealed, 0, []⟩ .leaf) "3 g" ⟨.repealed, 0, []⟩ .leaf) "4" ⟨.active, 5, []⟩ (.node .leaf "5" ⟨.active, 5, []⟩ .leaf)) "6" ⟨.active, 6, []⟩ (.node (.node (.node .leaf "7" ⟨.active, 4, []⟩ .leaf) "8" ⟨.active, 3, []⟩ .leaf) "9" ⟨.active, 4, []⟩ (.node .leaf "9 a" ⟨.repealed, 0, []⟩ .leaf))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 195 af 07/03/2008 -> LBK nr 797 af 06/08/2019 § 7, stk. 5: stk exceeds maxStk in BST. --/
theorem fault_0_B20080019505_check :
    checkOnePara paras "B20080019505 Indledning (I medfør af)" "A20190079729 " "7" 5 =
    some ⟨"B20080019505 Indledning (I medfør af)", "A20190079729 § 7, stk. 5", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20080019505_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 5 > 0 ∧ info.maxStk > 0 ∧ 5 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20080019505_check rfl

/-- BEK nr 1010 af 24/10/2012 -> LBK nr 797 af 06/08/2019 § 3 f: repealed placeholder in BST. --/
theorem fault_1_B20120101005_check :
    checkOnePara paras "B20120101005 Indledning (I medfør af)" "A20190079729 " "3 f" 1 =
    some ⟨"B20120101005 Indledning (I medfør af)", "A20190079729 § 3 f", "repealed_para"⟩ := by
  decide +kernel

theorem fault_1_B20120101005_repealed : ∃ info, paras.mem "3 f" info ∧ info.status = ParaStatus.repealed :=
  checkOnePara_repealed_sound fault_1_B20120101005_check rfl

/-- BEK nr 1010 af 24/10/2012 -> LBK nr 797 af 06/08/2019 § 3 f: repealed placeholder in BST. --/
theorem fault_2_B20120101005_check :
    checkOnePara paras "B20120101005 Indledning (I medfør af)" "A20190079729 " "3 f" 2 =
    some ⟨"B20120101005 Indledning (I medfør af)", "A20190079729 § 3 f", "repealed_para"⟩ := by
  decide +kernel

theorem fault_2_B20120101005_repealed : ∃ info, paras.mem "3 f" info ∧ info.status = ParaStatus.repealed :=
  checkOnePara_repealed_sound fault_2_B20120101005_check rfl

end DkHjemmel.Acts.Act_A20190079729
