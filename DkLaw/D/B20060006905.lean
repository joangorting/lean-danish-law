import DkLaw.Basic

namespace DkLaw.D.B20060006905
open DkLaw

def law : Law :=
  ⟨"B20060006905", "/eli/lta/2006/69", "BEKH",
   "Bekendtgørelse om ophævelse af lov om CO2-kvoter for elproduktion", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060006905
