import DkLaw.Basic

namespace DkLaw.D.B20260110705
open DkLaw

def law : Law :=
  ⟨"B20260110705", "/eli/lta/2026/1107", "BEKH",
   "Bekendtgørelse om arbejdsgiveres betaling for administrationen af FerieKonto", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260110705
