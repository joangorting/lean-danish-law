import DkLaw.Basic

namespace DkLaw.D.B20180036205
open DkLaw

def law : Law :=
  ⟨"B20180036205", "/eli/lta/2018/362", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til landsdækkende frivillige sociale organisationer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 3, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 6, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 3, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 12", "15", 0⟩, ⟨"§ 22, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 2", "21", 2⟩, ⟨"§ 24, stk. 1", "27", 0⟩, ⟨"§ 24, stk. 1", "31", 0⟩, ⟨"§ 26, stk. 3", "23", 0⟩, ⟨"§ 26, stk. 3", "24", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 31", "31", 0⟩, ⟨"§ 31", "23", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 31", "§ 23, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180036205
