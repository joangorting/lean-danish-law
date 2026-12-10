import DkLaw.Basic

namespace DkLaw.D.B20250076605
open DkLaw

def law : Law :=
  ⟨"B20250076605", "/eli/lta/2025/766", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om mærkning af demensegnede plejeboliger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250076605
