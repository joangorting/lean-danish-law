import DkLaw.Basic

namespace DkLaw.D.B20250104105
open DkLaw

def law : Law :=
  ⟨"B20250104105", "/eli/lta/2025/1041", "BEKH",
   "Bekendtgørelse om ophævelse af cirkulære og visse meddelelser på Ministeriet for Fødevarer, Landbrug og Fiskeris område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250104105
