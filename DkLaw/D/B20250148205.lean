import DkLaw.Basic

namespace DkLaw.D.B20250148205
open DkLaw

def law : Law :=
  ⟨"B20250148205", "/eli/lta/2025/1482", "BEKH",
   "Bekendtgørelse om fortegnelse over erhvervssygdomme anmeldt før 1. januar 2005", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250148205
