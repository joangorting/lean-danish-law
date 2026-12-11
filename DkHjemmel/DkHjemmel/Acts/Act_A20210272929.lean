import DkHjemmel.Basic
open DkHjemmel

namespace DkHjemmel.Acts.Act_A20210272929

/-- Layer 1 structural paragraph BST for LBK nr 2729 af 21/12/2021 (A20210272929). --/
def paras : BST ParaInfo :=
  (.node (.node (.node (.node (.node .leaf "1" ⟨.active, 3, []⟩ .leaf) "10" ⟨.active, 3, []⟩ (.node .leaf "10 a" ⟨.repealed, 0, []⟩ .leaf)) "11" ⟨.repealed, 0, []⟩ (.node (.node .leaf "12" ⟨.active, 1, []⟩ .leaf) "13" ⟨.repealed, 0, []⟩ (.node .leaf "13 a" ⟨.repealed, 0, []⟩ .leaf))) "13 b" ⟨.repealed, 0, []⟩ (.node (.node (.node .leaf "14" ⟨.active, 3, []⟩ .leaf) "15" ⟨.active, 1, []⟩ (.node .leaf "16" ⟨.repealed, 0, []⟩ .leaf)) "17" ⟨.repealed, 0, []⟩ (.node (.node .leaf "17 a" ⟨.repealed, 0, []⟩ .leaf) "18" ⟨.active, 5, []⟩ (.node .leaf "19" ⟨.repealed, 0, []⟩ .leaf)))) "2" ⟨.active, 3, []⟩ (.node (.node (.node (.node .leaf "2 a" ⟨.active, 1, []⟩ .leaf) "20" ⟨.active, 1, []⟩ (.node .leaf "21" ⟨.active, 1, []⟩ .leaf)) "22" ⟨.active, 1, []⟩ (.node (.node .leaf "3" ⟨.active, 4, []⟩ .leaf) "4" ⟨.active, 6, []⟩ (.node .leaf "5" ⟨.active, 5, []⟩ .leaf))) "6" ⟨.active, 3, []⟩ (.node (.node (.node .leaf "6 a" ⟨.active, 2, []⟩ .leaf) "6 b" ⟨.active, 6, []⟩ (.node .leaf "6 c" ⟨.active, 1, []⟩ .leaf)) "7" ⟨.repealed, 0, []⟩ (.node (.node .leaf "8" ⟨.repealed, 0, []⟩ .leaf) "9" ⟨.active, 1, []⟩ .leaf))))

theorem paras_sorted : paras.isSorted = true := by
  decide +kernel

/-- BEK nr 515 af 16/06/1994 -> LBK nr 2729 af 21/12/2021 § 13 a: repealed placeholder in BST. --/
theorem fault_0_B19940051505_check :
    checkOnePara paras "B19940051505 Indledning (I medfør af)" "A20210272929 " "13 a" 0 =
    some ⟨"B19940051505 Indledning (I medfør af)", "A20210272929 § 13 a", "repealed_para"⟩ := by
  decide +kernel

theorem fault_0_B19940051505_repealed : ∃ info, paras.mem "13 a" info ∧ info.status = ParaStatus.repealed :=
  checkOnePara_repealed_sound fault_0_B19940051505_check rfl

end DkHjemmel.Acts.Act_A20210272929
