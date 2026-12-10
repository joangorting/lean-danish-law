import DkLaw.Basic

namespace DkLaw.D.B20260110205
open DkLaw

def law : Law :=
  ⟨"B20260110205", "/eli/lta/2026/1102", "BEKH",
   "Bekendtgørelse om økonomiske rammer for frit valg til private specialsygehuse m.v. og for specialiseret ambulant behandling på Øfeldt Centrene", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260110205
