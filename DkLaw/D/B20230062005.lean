import DkLaw.Basic

namespace DkLaw.D.B20230062005
open DkLaw

def law : Law :=
  ⟨"B20230062005", "/eli/lta/2023/620", "BEKH",
   "Bekendtgørelse om visse forureninger i fødevarer og om straffebestemmelser for overtrædelse af relaterede EU-retsakter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230062005
