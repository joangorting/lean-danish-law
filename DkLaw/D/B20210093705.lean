import DkLaw.Basic

namespace DkLaw.D.B20210093705
open DkLaw

def law : Law :=
  ⟨"B20210093705", "/eli/lta/2021/937", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af fødevareforordningen, gennemførelsesforordningen for animalske fødevarer og gennemførelsesforordningen om sporbarhedskrav for spirer og frø be", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210093705
