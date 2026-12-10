import DkLaw.Basic

namespace DkLaw.D.B20160018705
open DkLaw

def law : Law :=
  ⟨"B20160018705", "/eli/lta/2016/187", "BEKH",
   "Bekendtgørelse om konvertering af pensionstilsagn i Arbejdsmarkedets Tillægspension afgivet før 1. januar 2016", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160018705
