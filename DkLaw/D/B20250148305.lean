import DkLaw.Basic

namespace DkLaw.D.B20250148305
open DkLaw

def law : Law :=
  ⟨"B20250148305", "/eli/lta/2025/1483", "BEKH",
   "Bekendtgørelse om fortegnelse over erhvervssygdomme anmeldt fra 1. januar 2005", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 7", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250148305
