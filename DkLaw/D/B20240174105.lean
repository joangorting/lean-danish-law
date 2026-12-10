import DkLaw.Basic

namespace DkLaw.D.B20240174105
open DkLaw

def law : Law :=
  ⟨"B20240174105", "/eli/lta/2024/1741", "BEKH",
   "Bekendtgørelse om uafhængighed af medlemmer i det øverste ledelsesorgan i en kommunalt ejet varmeforsyningsvirksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240174105
