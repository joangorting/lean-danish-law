import DkLaw.Basic

namespace DkLaw.D.B20260103805
open DkLaw

def law : Law :=
  ⟨"B20260103805", "/eli/lta/2026/1038", "BEKH",
   "Bekendtgørelse om gebyrer for prøver, certifikater, kaldesignaler og identifikationsnumre", "Gebyrbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260103805
