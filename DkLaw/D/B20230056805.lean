import DkLaw.Basic

namespace DkLaw.D.B20230056805
open DkLaw

def law : Law :=
  ⟨"B20230056805", "/eli/lta/2023/568", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til landsdækkende frivillige sociale organisationer (ULFRI)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 3, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 6, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 16, stk. 2", "30", 0⟩, ⟨"§ 21, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "20", 2⟩, ⟨"§ 25, stk. 3", "22", 0⟩, ⟨"§ 25, stk. 3", "23", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 32", "29", 0⟩, ⟨"§ 32", "31", 0⟩, ⟨"§ 32", "22", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 32", "§ 22, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230056805
