import DkLaw.Basic

namespace DkLaw.D.B20250169905
open DkLaw

def law : Law :=
  ⟨"B20250169905", "/eli/lta/2025/1699", "BEKH",
   "Bekendtgørelse om karensperioder for Finanstilsynets ansatte", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250169905
