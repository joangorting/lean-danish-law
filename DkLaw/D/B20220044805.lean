import DkLaw.Basic

namespace DkLaw.D.B20220044805
open DkLaw

def law : Law :=
  ⟨"B20220044805", "/eli/lta/2022/448", "BEKH",
   "Bekendtgørelse om indholdet af stemmesedlen til brug ved folkeafstemningen den 1. juni 2022", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220044805
