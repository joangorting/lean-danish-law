import DkLaw.Basic

namespace DkLaw.D.B20240172205
open DkLaw

def law : Law :=
  ⟨"B20240172205", "/eli/lta/2024/1722", "BEKH",
   "Bekendtgørelse om samtykke til behandling af børn og unge ved den kommunale tandpleje og sundhedsplejerske", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240172205
