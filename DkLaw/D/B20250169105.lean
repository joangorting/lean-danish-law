import DkLaw.Basic

namespace DkLaw.D.B20250169105
open DkLaw

def law : Law :=
  ⟨"B20250169105", "/eli/lta/2025/1691", "BEKH",
   "Bekendtgørelse om fast ophold i boligen ved beregning af boligstøtte for personer, der anbringes eller indlægges på en psykiatrisk afdeling eller institution, personer i forvaring, varetægtsfængslede ", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250169105
