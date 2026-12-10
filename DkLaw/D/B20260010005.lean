import DkLaw.Basic

namespace DkLaw.D.B20260010005
open DkLaw

def law : Law :=
  ⟨"B20260010005", "/eli/lta/2026/100", "BEKH",
   "Bekendtgørelse om Styrelsen for Arbejdsmarked og Rekrutterings behandling af personoplysninger med kunstig intelligens eller lignende digitale løsninger i styrelsens opgavevaretagelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 11", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260010005
