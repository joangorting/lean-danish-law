import DkLaw.Basic

namespace DkLaw.D.B20250032405
open DkLaw

def law : Law :=
  ⟨"B20250032405", "/eli/lta/2025/324", "BEKH",
   "Bekendtgørelse om politidirektørernes og statsadvokaternes adgang til at frafalde tiltale", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250032405
