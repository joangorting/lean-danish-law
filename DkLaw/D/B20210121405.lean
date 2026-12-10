import DkLaw.Basic

namespace DkLaw.D.B20210121405
open DkLaw

def law : Law :=
  ⟨"B20210121405", "/eli/lta/2021/1214", "BEKH",
   "Bekendtgørelse om Finanstilsynets anvendelse af administrative bødeforelæg for overtrædelse af visse bestemmelser på kapitalmarkedsområdet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210121405
