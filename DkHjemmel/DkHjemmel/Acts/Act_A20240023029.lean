import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20240023029

/-- Layer 1 structural paragraph BST for LBK nr 230 af 29/02/2024 (A20240023029). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 1, []⟩ .leaf) "10" ⟨.active, 7, []⟩ .leaf) "11" ⟨.active, 4, []⟩ (.node (.node .leaf "12" ⟨.active, 5, []⟩ .leaf) "13" ⟨.active, 6, []⟩ .leaf)) "14" ⟨.active, 9, []⟩ (.node (.node (.node .leaf "15" ⟨.active, 7, []⟩ .leaf) "16" ⟨.active, 4, []⟩ .leaf) "17" ⟨.active, 4, []⟩ (.node .leaf "18" ⟨.active, 4, []⟩ .leaf))) "19" ⟨.active, 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨.active, 3, []⟩ .leaf) "20" ⟨.active, 3, []⟩ .leaf) "21" ⟨.active, 2, []⟩ (.node (.node .leaf "22" ⟨.active, 4, []⟩ .leaf) "22 a" ⟨.active, 9, []⟩ .leaf)) "23" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "24" ⟨.active, 4, []⟩ .leaf) "25" ⟨.active, 3, []⟩ .leaf) "26" ⟨.active, 1, []⟩ (.node .leaf "27" ⟨.active, 5, []⟩ .leaf)))) "28" ⟨.active, 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨.active, 1, []⟩ .leaf) "3" ⟨.active, 3, []⟩ .leaf) "30" ⟨.active, 1, []⟩ (.node (.node .leaf "31" ⟨.active, 1, []⟩ .leaf) "32" ⟨.active, 1, []⟩ .leaf)) "33" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "34" ⟨.active, 1, []⟩ .leaf) "35" ⟨.active, 1, []⟩ .leaf) "36" ⟨.active, 1, []⟩ (.node .leaf "37" ⟨.active, 1, []⟩ .leaf))) "38" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 4, []⟩ .leaf) "40" ⟨.active, 1, []⟩ (.node (.node .leaf "41" ⟨.active, 1, []⟩ .leaf) "42" ⟨.active, 1, []⟩ .leaf)) "5" ⟨.active, 2, []⟩ (.node (.node (.node .leaf "6" ⟨.active, 2, []⟩ .leaf) "7" ⟨.active, 3, []⟩ .leaf) "8" ⟨.active, 5, []⟩ (.node .leaf "9" ⟨.active, 6, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 556 af 30/04/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_0_B20200055605_check :
    checkOnePara paras "B20200055605 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200055605 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20200055605_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20200055605_check rfl

/-- BEK nr 621 af 14/05/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_1_B20200062105_check :
    checkOnePara paras "B20200062105 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200062105 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_1_B20200062105_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_1_B20200062105_check rfl

/-- BEK nr 792 af 08/06/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_2_B20200079205_check :
    checkOnePara paras "B20200079205 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200079205 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_2_B20200079205_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_2_B20200079205_check rfl

/-- BEK nr 1133 af 02/07/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_3_B20200113305_check :
    checkOnePara paras "B20200113305 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200113305 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_3_B20200113305_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_3_B20200113305_check rfl

/-- BEK nr 1134 af 02/07/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_4_B20200113405_check :
    checkOnePara paras "B20200113405 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200113405 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_4_B20200113405_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_4_B20200113405_check rfl

/-- BEK nr 1167 af 14/07/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_5_B20200116705_check :
    checkOnePara paras "B20200116705 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200116705 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_5_B20200116705_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_5_B20200116705_check rfl

/-- BEK nr 1168 af 14/07/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_6_B20200116805_check :
    checkOnePara paras "B20200116805 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200116805 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_6_B20200116805_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_6_B20200116805_check rfl

/-- BEK nr 1169 af 14/07/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_7_B20200116905_check :
    checkOnePara paras "B20200116905 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200116905 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_7_B20200116905_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_7_B20200116905_check rfl

/-- BEK nr 1170 af 14/07/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_8_B20200117005_check :
    checkOnePara paras "B20200117005 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200117005 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_8_B20200117005_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_8_B20200117005_check rfl

/-- BEK nr 1820 af 03/12/2020 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_9_B20200182005_check :
    checkOnePara paras "B20200182005 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20200182005 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_9_B20200182005_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_9_B20200182005_check rfl

/-- BEK nr 48 af 14/01/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_10_B20210004805_check :
    checkOnePara paras "B20210004805 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210004805 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_10_B20210004805_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_10_B20210004805_check rfl

/-- BEK nr 49 af 14/01/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_11_B20210004905_check :
    checkOnePara paras "B20210004905 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210004905 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_11_B20210004905_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_11_B20210004905_check rfl

/-- BEK nr 115 af 29/01/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_12_B20210011505_check :
    checkOnePara paras "B20210011505 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210011505 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_12_B20210011505_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_12_B20210011505_check rfl

/-- BEK nr 492 af 22/03/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_13_B20210049205_check :
    checkOnePara paras "B20210049205 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210049205 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_13_B20210049205_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_13_B20210049205_check rfl

/-- BEK nr 571 af 16/03/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_14_B20210057105_check :
    checkOnePara paras "B20210057105 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210057105 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_14_B20210057105_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_14_B20210057105_check rfl

/-- BEK nr 604 af 08/04/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_15_B20210060405_check :
    checkOnePara paras "B20210060405 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210060405 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_15_B20210060405_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_15_B20210060405_check rfl

/-- BEK nr 605 af 08/04/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_16_B20210060505_check :
    checkOnePara paras "B20210060505 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210060505 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_16_B20210060505_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_16_B20210060505_check rfl

/-- BEK nr 754 af 28/04/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_17_B20210075405_check :
    checkOnePara paras "B20210075405 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210075405 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_17_B20210075405_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_17_B20210075405_check rfl

/-- BEK nr 825 af 26/04/2021 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_18_B20210082505_check :
    checkOnePara paras "B20210082505 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20210082505 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_18_B20210082505_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_18_B20210082505_check rfl

/-- BEK nr 663 af 12/05/2022 -> LBK nr 230 af 29/02/2024 § 7, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_19_B20220066305_check :
    checkOnePara paras "B20220066305 Indledning (I medfør af)" "A20240023029 " "7" 4 =
    some ⟨"B20220066305 Indledning (I medfør af)", "A20240023029 § 7, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_19_B20220066305_stk_oob :
    ∃ info, paras.mem "7" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_19_B20220066305_check rfl

end DkHjemmel.Acts.Act_A20240023029
