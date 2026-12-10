import DkLaw.Basic

namespace DkLaw.D.B20240099205
open DkLaw

def law : Law :=
  ⟨"B20240099205", "/eli/lta/2024/992", "BEKH",
   "Bekendtgørelse om behandling af klager vedrørende vedvarende energianlæg og fastsættelse af frister i Energiklagenævnet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240099205
