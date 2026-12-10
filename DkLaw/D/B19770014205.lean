import DkLaw.Basic

namespace DkLaw.D.B19770014205
open DkLaw

def law : Law :=
  ⟨"B19770014205", "/eli/lta/1977/142", "BEKH",
   "Bekendtgørelse om forbud mod forhandling af særligt hastighedsøgende udstyr ('tuningsdele'), der kan anvendes til knallert. (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19770014205
