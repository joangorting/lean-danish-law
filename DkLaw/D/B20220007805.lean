import DkLaw.Basic

namespace DkLaw.D.B20220007805
open DkLaw

def law : Law :=
  ⟨"B20220007805", "/eli/lta/2022/78", "BEKH",
   "Bekendtgørelse om digital kommunikation ved ansøgning om optagelse på videregående uddannelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220007805
