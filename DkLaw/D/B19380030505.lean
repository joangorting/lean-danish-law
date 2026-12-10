import DkLaw.Basic

namespace DkLaw.D.B19380030505
open DkLaw

def law : Law :=
  ⟨"B19380030505", "/eli/lta/1938/305", "BEKH",
   "Bekendtgørelse angaaende Benyttelse af og Handel med Øl- og Mineralvandsflasker", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19380030505
