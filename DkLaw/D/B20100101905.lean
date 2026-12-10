import DkLaw.Basic

namespace DkLaw.D.B20100101905
open DkLaw

def law : Law :=
  ⟨"B20100101905", "/eli/lta/2010/1019", "BEKH",
   "Bekendtgørelse om tilskud til fastholdelse af vådområder", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 7, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 3, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "19", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 4⟩, ⟨"§ 19, stk. 1", "24", 3⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 20, stk. 1", "3", 6⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "24", 3⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 23, stk. 2", "24", 3⟩, ⟨"§ 24, stk. 3", "19", 0⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 26, stk. 2", "19", 2⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 27, stk. 1", "9", 0⟩, ⟨"§ 27, stk. 1", "10", 0⟩, ⟨"§ 27, stk. 1", "11", 0⟩, ⟨"§ 27, stk. 1", "15", 0⟩, ⟨"§ 27, stk. 2", "12", 0⟩, ⟨"§ 27, stk. 2", "13", 0⟩, ⟨"§ 27, stk. 2", "14", 0⟩, ⟨"§ 27, stk. 2", "16", 0⟩, ⟨"§ 27, stk. 2", "17", 0⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 2", "31", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 30", "19", 0⟩, ⟨"§ 32, stk. 3", "32", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100101905
