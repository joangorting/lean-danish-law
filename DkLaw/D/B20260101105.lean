import DkLaw.Basic

namespace DkLaw.D.B20260101105
open DkLaw

def law : Law :=
  ⟨"B20260101105", "/eli/lta/2026/1011", "BEKH",
   "Bekendtgørelse for Færøerne om generel og udifferentieret registrering og opbevaring af oplysninger om en slutbrugers adgang til internettet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260101105
