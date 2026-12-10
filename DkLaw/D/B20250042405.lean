import DkLaw.Basic

namespace DkLaw.D.B20250042405
open DkLaw

def law : Law :=
  ⟨"B20250042405", "/eli/lta/2025/424", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af højpatogen aviær influenza ved Gundsømagle i Roskilde Kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250042405
