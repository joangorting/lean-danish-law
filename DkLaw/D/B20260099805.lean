import DkLaw.Basic

namespace DkLaw.D.B20260099805
open DkLaw

def law : Law :=
  ⟨"B20260099805", "/eli/lta/2026/998", "BEKH",
   "Bekendtgørelse om gebyr for indbringelse af klager for Praksisklagenævnet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 2⟩, ⟨"§ 3", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260099805
