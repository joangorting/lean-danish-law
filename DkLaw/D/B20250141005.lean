import DkLaw.Basic

namespace DkLaw.D.B20250141005
open DkLaw

def law : Law :=
  ⟨"B20250141005", "/eli/lta/2025/1410", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om installation og plombering af hastighedsbegrænsere i lastbiler og busser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250141005
