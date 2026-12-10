import DkLaw.Basic

namespace DkLaw.D.B20220071905
open DkLaw

def law : Law :=
  ⟨"B20220071905", "/eli/lta/2022/719", "BEKH",
   "Bekendtgørelse om læreplaner for visse fag og forløb i de gymnasiale uddannelser, hf-enkeltfag og gymnasiale indslusningskurser for flygtninge og indvandrere", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220071905
