import DkLaw.Basic

namespace DkLaw.D.B20250106905
open DkLaw

def law : Law :=
  ⟨"B20250106905", "/eli/lta/2025/1069", "BEKH",
   "Bekendtgørelse om oplysnings- og underretningspligter vedrørende sikkerhed og beredskab i telesektoren", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15", "2", 0⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "5", 1⟩, ⟨"§ 15", "5", 3⟩, ⟨"§ 15", "6", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 2⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "12", 1⟩, ⟨"§ 16, stk. 1", "12", 2⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "2", 1⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250106905
