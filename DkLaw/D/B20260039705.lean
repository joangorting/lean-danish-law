import DkLaw.Basic

namespace DkLaw.D.B20260039705
open DkLaw

def law : Law :=
  ⟨"B20260039705", "/eli/lta/2026/397", "BEKH",
   "Bekendtgørelse om generel og udifferentieret registrering af trafikdata fra og med den 30. marts 2026 til og med den 29. marts 2027 og opbevaring til og med den 29. marts 2028", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260039705
