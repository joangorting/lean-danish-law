import DkLaw.Basic

namespace DkLaw.D.B20250055405
open DkLaw

def law : Law :=
  ⟨"B20250055405", "/eli/lta/2025/554", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om svangerskabsafbrydelse og fosterreduktion", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250055405
