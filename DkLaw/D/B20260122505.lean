import DkLaw.Basic

namespace DkLaw.D.B20260122505
open DkLaw

def law : Law :=
  ⟨"B20260122505", "/eli/lta/2026/1225", "BEKH",
   "Bekendtgørelse om betaling for tjenestehandlinger i udenrigstjenesten", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 8, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 13, []⟩ .leaf)) "4" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "8", 0⟩, ⟨"§ 1, stk. 1", "14", 2⟩, ⟨"§ 1, stk. 1", "17", 0⟩, ⟨"§ 1, stk. 1", "20", 0⟩, ⟨"§ 1, stk. 1", "21", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 8", "25", 0⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 13", "25", 0⟩, ⟨"§ 4, stk. 4", "1", 0⟩, ⟨"§ 4, stk. 4", "2", 1⟩, ⟨"§ 4, stk. 10", "25", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "25", 0⟩, ⟨"§ 6, stk. 5", "25", 0⟩, ⟨"§ 9, stk. 2", "20", 0⟩, ⟨"§ 11, stk. 1", "19", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "20", 0⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "14", 3⟩, ⟨"§ 14, stk. 3", "1", 0⟩, ⟨"§ 15", "19", 0⟩, ⟨"§ 16", "19", 0⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 1", "2", 0⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 2", "2", 1⟩, ⟨"§ 21, stk. 2", "2", 2⟩, ⟨"§ 21, stk. 3", "2", 0⟩, ⟨"§ 21, stk. 3", "6", 0⟩, ⟨"§ 21, stk. 3", "21", 4⟩, ⟨"§ 21, stk. 4", "2", 1⟩, ⟨"§ 21, stk. 4", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260122505
