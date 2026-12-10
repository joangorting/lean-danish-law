import DkLaw.Basic

namespace DkLaw.D.B19830042705
open DkLaw

def law : Law :=
  ⟨"B19830042705", "/eli/lta/1983/427", "BEKH",
   "Bekendtgørelse om anvendelse af kontrolsystemer til forebyggelse af olieforurening fra fiskeskibe", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19830042705
