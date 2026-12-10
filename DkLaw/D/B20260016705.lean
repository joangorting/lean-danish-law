import DkLaw.Basic

namespace DkLaw.D.B20260016705
open DkLaw

def law : Law :=
  ⟨"B20260016705", "/eli/lta/2026/167", "BEKH",
   "Bekendtgørelse om gennemførelse af forkyndelsesforordningen (omarbejdning)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260016705
