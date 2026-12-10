import DkLaw.Basic

namespace DkLaw.D.B20250063905
open DkLaw

def law : Law :=
  ⟨"B20250063905", "/eli/lta/2025/639", "BEKH",
   "Bekendtgørelse om fastsættelse af årsløn efter arbejdsskadesikringsloven", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "8", 0⟩, ⟨"§ 1", "6", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 2", "14", 0⟩, ⟨"§ 3, stk. 2", "17", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 1", "24", 2⟩, ⟨"§ 6, stk. 2", "24", 2⟩, ⟨"§ 7, stk. 1", "24", 1⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 7", "7", 1⟩, ⟨"§ 7, stk. 7", "7", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 4", "15", 1⟩, ⟨"§ 14, stk. 4", "16", 1⟩, ⟨"§ 14, stk. 4", "17", 1⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 1", "14", 3⟩, ⟨"§ 16, stk. 1", "14", 4⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 2", "16", 3⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 22", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250063905
