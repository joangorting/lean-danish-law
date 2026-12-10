import DkLaw.Basic

namespace DkLaw.D.B20260107705
open DkLaw

def law : Law :=
  ⟨"B20260107705", "/eli/lta/2026/1077", "BEKH",
   "Bekendtgørelse om systematisk gennemgang af udvalgte sager om førtidspension", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 1, stk. 3", "7", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260107705
