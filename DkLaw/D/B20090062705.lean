import DkLaw.Basic

namespace DkLaw.D.B20090062705
open DkLaw

def law : Law :=
  ⟨"B20090062705", "/eli/lta/2009/627", "BEKH",
   "Bekendtgørelse om særlige advokater, der beskikkes i visse sager om administrativ udvisning af udlændinge", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090062705
