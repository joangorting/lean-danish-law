import DkLaw.Basic

namespace DkLaw.D.B20240083105
open DkLaw

def law : Law :=
  ⟨"B20240083105", "/eli/lta/2024/831", "BEKH",
   "Bekendtgørelse om gebyr for myndighedsbehandling af visse sager efter lov om miljøvurdering af planer og programmer og af konkrete projekter (VVM)", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 5", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240083105
