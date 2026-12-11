import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20260025729

/-- Layer 1 structural paragraph BST for LBK nr 257 af 09/02/2026 (A20260025729). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 4, []⟩ .leaf) "10" ⟨.active, 3, []⟩ .leaf) "10 a" ⟨.active, 3, []⟩ (.node (.node .leaf "11" ⟨.active, 1, []⟩ .leaf) "12" ⟨.active, 3, []⟩ .leaf)) "13" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "14" ⟨.active, 3, []⟩ .leaf) "15" ⟨.active, 2, []⟩ .leaf) "16" ⟨.active, 3, []⟩ (.node .leaf "16 a" ⟨.active, 2, []⟩ .leaf))) "17" ⟨.active, 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨.active, 2, []⟩ .leaf) "19" ⟨.repealed, 0, []⟩ .leaf) "2" ⟨.active, 1, []⟩ (.node .leaf "2 a" ⟨.active, 1, []⟩ .leaf)) "20" ⟨.repealed, 0, []⟩ (.node (.node (.node .leaf "21" ⟨.active, 1, []⟩ .leaf) "22" ⟨.active, 1, []⟩ .leaf) "23" ⟨.active, 2, []⟩ (.node .leaf "24" ⟨.active, 5, []⟩ .leaf)))) "25" ⟨.repealed, 0, []⟩ (.node (.node (.node (.node (.node .leaf "25 a" ⟨.active, 2, []⟩ .leaf) "26" ⟨.active, 3, []⟩ .leaf) "27" ⟨.active, 1, []⟩ (.node .leaf "28" ⟨.active, 3, []⟩ .leaf)) "29" ⟨.active, 4, []⟩ (.node (.node (.node .leaf "3" ⟨.active, 1, []⟩ .leaf) "30" ⟨.active, 3, []⟩ .leaf) "31" ⟨.active, 4, []⟩ (.node .leaf "31 a" ⟨.active, 1, []⟩ .leaf))) "32" ⟨.active, 3, []⟩ (.node (.node (.node (.node .leaf "33" ⟨.active, 1, []⟩ .leaf) "34" ⟨.active, 1, []⟩ .leaf) "35" ⟨.active, 1, []⟩ (.node .leaf "4" ⟨.repealed, 0, []⟩ .leaf)) "5" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "6" ⟨.active, 2, []⟩ .leaf) "7" ⟨.active, 3, []⟩ .leaf) "8" ⟨.active, 2, []⟩ (.node .leaf "9" ⟨.active, 3, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 239 af 23/03/2018 -> LBK nr 257 af 09/02/2026 § 8, stk. 3: stk exceeds maxStk in BST. --/
theorem fault_0_B20180023905_check :
    checkOnePara paras "B20180023905 Indledning (I medfør af)" "A20260025729 " "8" 3 =
    some ⟨"B20180023905 Indledning (I medfør af)", "A20260025729 § 8, stk. 3", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20180023905_stk_oob :
    ∃ info, paras.mem "8" info ∧ info.status = ParaStatus.active ∧ 3 > 0 ∧ info.maxStk > 0 ∧ 3 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20180023905_check rfl

end DkHjemmel.Acts.Act_A20260025729
