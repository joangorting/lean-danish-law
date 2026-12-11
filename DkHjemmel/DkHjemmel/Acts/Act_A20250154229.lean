import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20250154229

/-- Layer 1 structural paragraph BST for LBK nr 1542 af 18/11/2025 (A20250154229). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 2, []⟩ .leaf) "1 a" ⟨.active, 4, []⟩ .leaf) "1 b" ⟨.active, 1, []⟩ (.node .leaf "10" ⟨.active, 1, []⟩ .leaf)) "11" ⟨.active, 2, []⟩ (.node (.node (.node .leaf "12" ⟨.active, 2, []⟩ .leaf) "13" ⟨.active, 4, []⟩ .leaf) "14" ⟨.active, 4, []⟩ (.node .leaf "2" ⟨.repealed, 0, []⟩ .leaf))) "2 a" ⟨.active, 4, []⟩ (.node (.node (.node (.node .leaf "2 b" ⟨.active, 1, []⟩ .leaf) "2 c" ⟨.active, 2, []⟩ .leaf) "2 d" ⟨.active, 4, []⟩ (.node .leaf "2 e" ⟨.active, 4, []⟩ .leaf)) "2 f" ⟨.active, 2, []⟩ (.node (.node .leaf "2 g" ⟨.active, 2, []⟩ .leaf) "2 h" ⟨.active, 4, []⟩ (.node .leaf "2 i" ⟨.active, 5, []⟩ .leaf)))) "2 j" ⟨.active, 3, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨.active, 1, []⟩ .leaf) "3 a" ⟨.active, 3, []⟩ .leaf) "3 b" ⟨.active, 2, []⟩ (.node .leaf "3 c" ⟨.active, 8, []⟩ .leaf)) "3 d" ⟨.active, 2, []⟩ (.node (.node .leaf "3 e" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 3, []⟩ (.node .leaf "4 a" ⟨.active, 2, []⟩ .leaf))) "5" ⟨.active, 3, []⟩ (.node (.node (.node (.node .leaf "5 a" ⟨.active, 2, []⟩ .leaf) "5 b" ⟨.active, 1, []⟩ .leaf) "5 c" ⟨.active, 2, []⟩ (.node .leaf "5 d" ⟨.repealed, 0, []⟩ .leaf)) "6" ⟨.repealed, 0, []⟩ (.node (.node .leaf "7" ⟨.repealed, 0, []⟩ .leaf) "8" ⟨.repealed, 0, []⟩ (.node .leaf "9" ⟨.active, 2, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 716 af 21/06/2007 -> LBK nr 1542 af 18/11/2025 § 5, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_0_B20070071605_check :
    checkOnePara paras "B20070071605 Indledning (I medfør af)" "A20250154229 " "5" 4 =
    some ⟨"B20070071605 Indledning (I medfør af)", "A20250154229 § 5, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20070071605_stk_oob :
    ∃ info, paras.mem "5" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20070071605_check rfl

/-- BEK nr 1324 af 01/12/2010 -> LBK nr 1542 af 18/11/2025 § 5, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_1_B20100132405_check :
    checkOnePara paras "B20100132405 Indledning (I medfør af)" "A20250154229 " "5" 4 =
    some ⟨"B20100132405 Indledning (I medfør af)", "A20250154229 § 5, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_1_B20100132405_stk_oob :
    ∃ info, paras.mem "5" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_1_B20100132405_check rfl

end DkHjemmel.Acts.Act_A20250154229
