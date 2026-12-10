import DkLaw.Basic

namespace DkLaw.D.B20260087205
open DkLaw

def law : Law :=
  ⟨"B20260087205", "/eli/lta/2026/872", "BEKH",
   "Bekendtgørelse om ph.d.-uddannelsen ved universiteterne og visse videregående kunstneriske uddannelsesinstitutioner", "ph.d.-bekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 5, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 2, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 3, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "18", 2⟩, ⟨"§ 3, stk. 1", "18", 3⟩, ⟨"§ 5", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 3", "13", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 19, stk. 2", "32", 0⟩, ⟨"§ 19, stk. 2", "33", 2⟩, ⟨"§ 20", "15", 2⟩, ⟨"§ 23, stk. 2", "21", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29", "28", 1⟩, ⟨"§ 30, stk. 1", "9", 1⟩, ⟨"§ 30, stk. 1", "4", 1⟩, ⟨"§ 30, stk. 1", "10", 1⟩, ⟨"§ 30, stk. 1", "13", 1⟩, ⟨"§ 30, stk. 1", "11", 1⟩, ⟨"§ 30, stk. 1", "11", 2⟩, ⟨"§ 30, stk. 1", "33", 0⟩, ⟨"§ 30, stk. 1", "34", 1⟩, ⟨"§ 30, stk. 1", "15", 1⟩, ⟨"§ 30, stk. 1", "22", 1⟩, ⟨"§ 30, stk. 2", "6", 0⟩, ⟨"§ 31, stk. 1", "19", 1⟩, ⟨"§ 31, stk. 1", "19", 2⟩, ⟨"§ 31, stk. 1", "21", 1⟩, ⟨"§ 31, stk. 1", "23", 2⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 32", "11", 1⟩, ⟨"§ 32", "19", 1⟩, ⟨"§ 33, stk. 1", "11", 1⟩, ⟨"§ 34", "22", 3⟩, ⟨"§ 34", "23", 3⟩, ⟨"§ 34", "32", 1⟩, ⟨"§ 35, stk. 1", "35", 2⟩, ⟨"§ 35, stk. 1", "35", 3⟩, ⟨"§ 35, stk. 2", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260087205
