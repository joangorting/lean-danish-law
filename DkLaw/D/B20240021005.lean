import DkLaw.Basic

namespace DkLaw.D.B20240021005
open DkLaw

def law : Law :=
  ⟨"B20240021005", "/eli/lta/2024/210", "BEKH",
   "Bekendtgørelse for Grønland om Danmarks Nationalbanks indkaldelse af visse pengesedler", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240021005
