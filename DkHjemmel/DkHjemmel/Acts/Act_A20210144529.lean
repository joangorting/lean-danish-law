import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20210144529

/-- Layer 1 structural paragraph BST for LBK nr 1445 af 21/06/2021 (A20210144529). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.repealed, 0, []⟩ .leaf) "10" ⟨.repealed, 0, []⟩ .leaf) "11" ⟨.active, 5, []⟩ (.node (.node .leaf "11 a" ⟨.active, 7, []⟩ .leaf) "11 b" ⟨.repealed, 0, []⟩ .leaf)) "12" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "13" ⟨.active, 2, []⟩ .leaf) "14" ⟨.repealed, 0, []⟩ .leaf) "14 a" ⟨.active, 8, []⟩ (.node .leaf "15" ⟨.active, 4, []⟩ .leaf))) "16" ⟨.repealed, 0, []⟩ (.node (.node (.node (.node .leaf "16 a" ⟨.active, 8, []⟩ .leaf) "16 b" ⟨.repealed, 0, []⟩ .leaf) "17" ⟨.active, 6, []⟩ (.node .leaf "18" ⟨.repealed, 0, []⟩ .leaf)) "18 a" ⟨.repealed, 0, []⟩ (.node (.node (.node .leaf "19" ⟨.repealed, 0, []⟩ .leaf) "19 a" ⟨.repealed, 0, []⟩ .leaf) "19 b" ⟨.repealed, 0, []⟩ (.node .leaf "19 c" ⟨.repealed, 0, []⟩ .leaf)))) "2" ⟨.repealed, 0, []⟩ (.node (.node (.node (.node (.node .leaf "20" ⟨.active, 1, []⟩ .leaf) "21" ⟨.active, 1, []⟩ .leaf) "22" ⟨.active, 4, []⟩ (.node (.node .leaf "22 a" ⟨.active, 1, []⟩ .leaf) "23" ⟨.active, 1, []⟩ .leaf)) "24" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "25" ⟨.active, 1, []⟩ .leaf) "26" ⟨.active, 1, []⟩ .leaf) "27" ⟨.active, 1, []⟩ (.node .leaf "28" ⟨.active, 1, []⟩ .leaf))) "29" ⟨.active, 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨.active, 3, []⟩ .leaf) "30" ⟨.active, 2, []⟩ .leaf) "4" ⟨.repealed, 0, []⟩ (.node .leaf "5" ⟨.repealed, 0, []⟩ .leaf)) "5 a" ⟨.repealed, 0, []⟩ (.node (.node (.node .leaf "6" ⟨.repealed, 0, []⟩ .leaf) "7" ⟨.repealed, 0, []⟩ .leaf) "8" ⟨.repealed, 0, []⟩ (.node .leaf "9" ⟨.repealed, 0, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 986 af 18/10/2005 -> LBK nr 1445 af 21/06/2021 § 12, stk. 2: stk exceeds maxStk in BST. --/
theorem fault_0_B20050098605_check :
    checkOnePara paras "B20050098605 Indledning (I medfør af)" "A20210144529 " "12" 2 =
    some ⟨"B20050098605 Indledning (I medfør af)", "A20210144529 § 12, stk. 2", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B20050098605_stk_oob :
    ∃ info, paras.mem "12" info ∧ info.status = ParaStatus.active ∧ 2 > 0 ∧ info.maxStk > 0 ∧ 2 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B20050098605_check rfl

end DkHjemmel.Acts.Act_A20210144529
