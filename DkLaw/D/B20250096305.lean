import DkLaw.Basic

namespace DkLaw.D.B20250096305
open DkLaw

def law : Law :=
  ⟨"B20250096305", "/eli/lta/2025/963", "BEKH",
   "Bekendtgørelse om sikkerhedsgodkendelse af personer, som har funktioner inden for telesektoren", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 3⟩, ⟨"§ 13, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250096305
