import DkLaw.Basic

namespace DkLaw.D.B20250060805
open DkLaw

def law : Law :=
  ⟨"B20250060805", "/eli/lta/2025/608", "BEKH",
   "Bekendtgørelse om helbreds- og kompetencekrav til visse sikkerhedsklassificerede funktioner på jernbaneområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "9", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 13", "10", 2⟩, ⟨"§ 13", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250060805
