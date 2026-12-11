import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20250105929

/-- Layer 1 structural paragraph BST for LBK nr 1059 af 21/08/2025 (A20250105929). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 2, []⟩ .leaf) "10" ⟨.active, 2, []⟩ .leaf) "11" ⟨.active, 3, []⟩ (.node .leaf "11 a" ⟨.active, 3, []⟩ .leaf)) "12" ⟨.active, 6, []⟩ (.node (.node (.node .leaf "13" ⟨.active, 5, []⟩ .leaf) "14" ⟨.active, 5, []⟩ .leaf) "15" ⟨.active, 4, []⟩ (.node .leaf "15 a" ⟨.active, 3, []⟩ .leaf))) "15 b" ⟨.active, 5, []⟩ (.node (.node (.node (.node .leaf "16" ⟨.active, 4, []⟩ .leaf) "17" ⟨.active, 5, []⟩ .leaf) "18" ⟨.active, 5, []⟩ (.node .leaf "19" ⟨.active, 4, []⟩ .leaf)) "19 a" ⟨.active, 2, []⟩ (.node (.node (.node .leaf "2" ⟨.active, 1, []⟩ .leaf) "20" ⟨.active, 3, []⟩ .leaf) "21" ⟨.active, 1, []⟩ (.node .leaf "22" ⟨.active, 3, []⟩ .leaf)))) "23" ⟨.active, 2, []⟩ (.node (.node (.node (.node (.node .leaf "24" ⟨.active, 2, []⟩ .leaf) "25" ⟨.active, 4, []⟩ .leaf) "26" ⟨.active, 2, []⟩ (.node .leaf "27" ⟨.active, 1, []⟩ .leaf)) "28" ⟨.active, 2, []⟩ (.node (.node (.node .leaf "28 a" ⟨.active, 3, []⟩ .leaf) "29" ⟨.active, 3, []⟩ .leaf) "29 a" ⟨.active, 4, []⟩ (.node .leaf "29 b" ⟨.active, 3, []⟩ .leaf))) "3" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "30" ⟨.active, 2, []⟩ .leaf) "31" ⟨.active, 2, []⟩ .leaf) "32" ⟨.active, 1, []⟩ (.node .leaf "33" ⟨.active, 1, []⟩ .leaf)) "34" ⟨.active, 2, []⟩ (.node (.node .leaf "35" ⟨.active, 1, []⟩ .leaf) "36" ⟨.active, 2, []⟩ (.node .leaf "37" ⟨.active, 3, []⟩ .leaf))))) "38" ⟨.active, 2, []⟩ (.node (.node (.node (.node (.node (.node .leaf "39" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 4, []⟩ .leaf) "40" ⟨.active, 1, []⟩ (.node .leaf "41" ⟨.active, 4, []⟩ .leaf)) "42" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "43" ⟨.active, 2, []⟩ .leaf) "44" ⟨.active, 2, []⟩ .leaf) "45" ⟨.active, 2, []⟩ (.node .leaf "46" ⟨.active, 3, []⟩ .leaf))) "46 a" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "46 b" ⟨.active, 1, []⟩ .leaf) "47" ⟨.active, 2, []⟩ .leaf) "48" ⟨.active, 3, []⟩ (.node .leaf "49" ⟨.active, 2, []⟩ .leaf)) "5" ⟨.active, 3, []⟩ (.node (.node .leaf "50" ⟨.active, 5, []⟩ .leaf) "51" ⟨.active, 3, []⟩ (.node .leaf "52" ⟨.active, 3, []⟩ .leaf)))) "53" ⟨.active, 2, []⟩ (.node (.node (.node (.node (.node .leaf "53 a" ⟨.active, 2, []⟩ .leaf) "54" ⟨.active, 8, []⟩ .leaf) "55" ⟨.active, 1, []⟩ (.node .leaf "56" ⟨.active, 5, []⟩ .leaf)) "57" ⟨.active, 5, []⟩ (.node (.node (.node .leaf "58" ⟨.active, 2, []⟩ .leaf) "59" ⟨.active, 2, []⟩ .leaf) "59 a" ⟨.active, 2, []⟩ (.node .leaf "6" ⟨.active, 2, []⟩ .leaf))) "60" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "61" ⟨.active, 4, []⟩ .leaf) "62" ⟨.active, 1, []⟩ .leaf) "63" ⟨.active, 1, []⟩ (.node .leaf "64" ⟨.active, 3, []⟩ .leaf)) "65" ⟨.active, 1, []⟩ (.node (.node .leaf "7" ⟨.active, 1, []⟩ .leaf) "8" ⟨.active, 4, []⟩ (.node .leaf "9" ⟨.active, 2, []⟩ .leaf))))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 724 af 22/04/2021 -> LBK nr 1059 af 21/08/2025 § 23, stk. 4: stk exceeds maxStk in BST. --/
theorem fault_0_B20210072405_check :
    checkOnePara paras "B20210072405 Indledning (I medfør af)" "A20250105929 " "23" 4 =
    some ⟨"B20210072405 Indledning (I medfør af)", "A20250105929 § 23, stk. 4", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20210072405_stk_oob :
    ∃ info, paras.mem "23" info ∧ info.status = ParaStatus.active ∧ 4 > 0 ∧ info.maxStk > 0 ∧ 4 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20210072405_check rfl

end DkHjemmel.Acts.Act_A20250105929
