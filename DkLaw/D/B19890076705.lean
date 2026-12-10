import DkLaw.Basic

namespace DkLaw.D.B19890076705
open DkLaw

def law : Law :=
  ⟨"B19890076705", "/eli/lta/1989/767", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 11 for Sønderjyllands Amtskommune om støtte til kollektive varmeforsyningsanlæg", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890076705
