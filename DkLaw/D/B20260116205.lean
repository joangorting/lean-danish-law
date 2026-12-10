import DkLaw.Basic

namespace DkLaw.D.B20260116205
open DkLaw

def law : Law :=
  ⟨"B20260116205", "/eli/lta/2026/1162", "BEKH",
   "Bekendtgørelse om godkendelse til uddannelse af lokomotivførere på jernbaneområdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 2", "9", 2⟩, ⟨"§ 10, stk. 3", "9", 2⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 17, stk. 2", "5", 0⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23", "3", 0⟩, ⟨"§ 23", "5", 0⟩, ⟨"§ 23", "8", 0⟩, ⟨"§ 23", "9", 0⟩, ⟨"§ 23", "11", 0⟩, ⟨"§ 26, stk. 1", "3", 0⟩, ⟨"§ 26, stk. 1", "8", 1⟩, ⟨"§ 26, stk. 1", "8", 4⟩, ⟨"§ 26, stk. 1", "9", 1⟩, ⟨"§ 26, stk. 1", "9", 4⟩, ⟨"§ 26, stk. 1", "11", 0⟩, ⟨"§ 26, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260116205
