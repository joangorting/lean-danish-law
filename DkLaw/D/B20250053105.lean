import DkLaw.Basic

namespace DkLaw.D.B20250053105
open DkLaw

def law : Law :=
  ⟨"B20250053105", "/eli/lta/2025/531", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om europæisk kritisk infrastruktur på jernbaneområdet (EPCIP-direktivet)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250053105
