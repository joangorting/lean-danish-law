import DkLaw.Basic

namespace DkLaw.D.B20050050205
open DkLaw

def law : Law :=
  ⟨"B20050050205", "/eli/lta/2005/502", "BEKH",
   "Bekendtgørelse om offentlige forlystelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 7, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 2", "18", 1⟩, ⟨"§ 4, stk. 5", "16", 2⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 1", "21", 0⟩, ⟨"§ 16, stk. 1", "23", 0⟩, ⟨"§ 16, stk. 2", "4", 5⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "21", 3⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 4", "21", 7⟩, ⟨"§ 16, stk. 4", "21", 3⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18, stk. 2", "21", 3⟩, ⟨"§ 18, stk. 3", "16", 2⟩, ⟨"§ 18, stk. 4", "16", 2⟩, ⟨"§ 18, stk. 5", "21", 3⟩, ⟨"§ 18, stk. 5", "16", 2⟩, ⟨"§ 19, stk. 1", "18", 2⟩, ⟨"§ 20, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 2", "19", 0⟩, ⟨"§ 21, stk. 2", "16", 2⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 5", "18", 4⟩, ⟨"§ 21, stk. 5", "21", 2⟩, ⟨"§ 21, stk. 6", "21", 2⟩, ⟨"§ 21, stk. 6", "21", 5⟩, ⟨"§ 21, stk. 7", "21", 2⟩, ⟨"§ 21, stk. 7", "21", 5⟩, ⟨"§ 22", "18", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 24, stk. 1", "1", 2⟩, ⟨"§ 24, stk. 1", "10", 0⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "15", 2⟩, ⟨"§ 24, stk. 1", "20", 1⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 24, stk. 1", "3", 0⟩, ⟨"§ 24, stk. 2", "21", 7⟩, ⟨"§ 25, stk. 3", "18", 2⟩, ⟨"§ 25, stk. 3", "18", 3⟩, ⟨"§ 25, stk. 3", "20", 0⟩, ⟨"§ 25, stk. 3", "21", 1⟩, ⟨"§ 25, stk. 3", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050050205
