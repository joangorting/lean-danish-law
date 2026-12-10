import DkLaw.Basic

namespace DkLaw.D.B20240113105
open DkLaw

def law : Law :=
  ⟨"B20240113105", "/eli/lta/2024/1131", "BEKH",
   "Bekendtgørelse om revision af hhv. statsligt, resultatafhængigt tilskud i 2024 til regionernes sygehusvæsen (Nærhedsfinansiering), kommunal medfinansiering på sundhedsområdet samt regioners betaling f", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240113105
