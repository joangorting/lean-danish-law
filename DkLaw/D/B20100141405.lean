import DkLaw.Basic

namespace DkLaw.D.B20100141405
open DkLaw

def law : Law :=
  ⟨"B20100141405", "/eli/lta/2010/1414", "BEKH",
   "Bekendtgørelse om personer indlagt på psykiatrisk afdeling i henhold til strafferetlig afgørelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100141405
