import DkLaw.Basic

namespace DkLaw.D.B20260122205
open DkLaw

def law : Law :=
  ⟨"B20260122205", "/eli/lta/2026/1222", "BEKH",
   "Bekendtgørelse om de faglige udvalgs behandling af sager om godkendelse af virksomheder som læresteder for elever og lærlinge i erhvervsuddannelser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 1", "5", 4⟩, ⟨"§ 7, stk. 5", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260122205
