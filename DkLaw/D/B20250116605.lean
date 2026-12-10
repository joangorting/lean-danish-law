import DkLaw.Basic

namespace DkLaw.D.B20250116605
open DkLaw

def law : Law :=
  ⟨"B20250116605", "/eli/lta/2025/1166", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om revisorerklæring i visse sager om transfer pricing", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250116605
