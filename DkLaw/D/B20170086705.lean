import DkLaw.Basic

namespace DkLaw.D.B20170086705
open DkLaw

def law : Law :=
  ⟨"B20170086705", "/eli/lta/2017/867", "BEKH",
   "Bekendtgørelse om ansvarlig myndighed for administrationen af lov om udbyttedeling ved anvendelse af genetiske ressourcer og straf for overtrædelse af Europa-Parlamentets og Rådets forordning (EU) nr.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170086705
