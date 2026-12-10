import DkLaw.Basic

namespace DkLaw.D.B20120146005
open DkLaw

def law : Law :=
  ⟨"B20120146005", "/eli/lta/2012/1460", "BEKH",
   "Bekendtgørelse om konvertering af pensionstilsagn afgivet før 1. januar 2012", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120146005
