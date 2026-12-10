import DkLaw.Basic

namespace DkLaw.D.B20260022205
open DkLaw

def law : Law :=
  ⟨"B20260022205", "/eli/lta/2026/222", "BEKH",
   "Bekendtgørelse om indberetning af data om kommunale sundhedsindsatser fra kommunalbestyrelser til Sundhedsdatastyrelsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260022205
