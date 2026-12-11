import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20180021929

/-- Layer 1 structural paragraph BST for LBK nr 219 af 06/03/2018 (A20180021929). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 4, []⟩ .leaf) "10" ⟨.active, 6, []⟩ .leaf) "11" ⟨.active, 4, []⟩ (.node (.node .leaf "12" ⟨.active, 5, []⟩ .leaf) "13" ⟨.active, 3, []⟩ .leaf)) "14" ⟨.active, 1, []⟩ (.node (.node (.node .leaf "15" ⟨.active, 2, []⟩ .leaf) "16" ⟨.active, 7, []⟩ .leaf) "17" ⟨.active, 1, []⟩ (.node (.node .leaf "18" ⟨.active, 5, []⟩ .leaf) "19" ⟨.active, 3, []⟩ .leaf))) "19 a" ⟨.active, 2, []⟩ (.node (.node (.node (.node .leaf "19 b" ⟨.active, 2, []⟩ .leaf) "2" ⟨.active, 1, []⟩ .leaf) "20" ⟨.active, 4, []⟩ (.node (.node .leaf "21" ⟨.active, 2, []⟩ .leaf) "21 a" ⟨.active, 1, []⟩ .leaf)) "22" ⟨.active, 4, []⟩ (.node (.node (.node .leaf "23" ⟨.active, 8, []⟩ .leaf) "24" ⟨.active, 4, []⟩ .leaf) "25" ⟨.active, 2, []⟩ (.node .leaf "26" ⟨.repealed, 0, []⟩ .leaf)))) "27" ⟨.active, 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨.active, 1, []⟩ .leaf) "29" ⟨.active, 1, []⟩ .leaf) "3" ⟨.active, 2, []⟩ (.node (.node .leaf "30" ⟨.repealed, 0, []⟩ .leaf) "31" ⟨.active, 1, []⟩ .leaf)) "32" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "32 a" ⟨.active, 4, []⟩ .leaf) "33" ⟨.active, 5, []⟩ .leaf) "33 a" ⟨.active, 3, []⟩ (.node .leaf "34" ⟨.active, 6, []⟩ .leaf))) "34 a" ⟨.active, 2, []⟩ (.node (.node (.node (.node .leaf "35" ⟨.active, 9, []⟩ .leaf) "36" ⟨.active, 1, []⟩ .leaf) "4" ⟨.active, 2, []⟩ (.node (.node .leaf "5" ⟨.active, 1, []⟩ .leaf) "6" ⟨.active, 4, []⟩ .leaf)) "7" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "7 a" ⟨.active, 2, []⟩ .leaf) "8" ⟨.active, 3, []⟩ .leaf) "8 a" ⟨.active, 1, []⟩ (.node .leaf "9" ⟨.active, 1, []⟩ .leaf)))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 589 af 27/06/1994 -> LBK nr 219 af 06/03/2018 § 19 a, stk. 5: stk exceeds maxStk in BST. --/
theorem fault_0_B19940058905_check :
    checkOnePara paras "B19940058905 Indledning (I medfør af)" "A20180021929 " "19 a" 5 =
    some ⟨"B19940058905 Indledning (I medfør af)", "A20180021929 § 19 a, stk. 5", "stk_out_of_range"⟩ := by
  decide +kernel

theorem fault_0_B19940058905_stk_oob :
    ∃ info, paras.mem "19 a" info ∧ info.status = ParaStatus.active ∧ 5 > 0 ∧ info.maxStk > 0 ∧ 5 > info.maxStk :=
  checkOnePara_stk_oob_sound fault_0_B19940058905_check rfl

end DkHjemmel.Acts.Act_A20180021929
