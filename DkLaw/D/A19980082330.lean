import DkLaw.Basic

namespace DkLaw.D.A19980082330
open DkLaw

def law : Law :=
  ⟨"A19980082330", "/eli/lta/1998/823", "LOVH",
   "Lov om beskyttelse af gravfreden ved vraget efter passagerskibet »M/S Estonia«", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19980082330
