import DkLaw.Basic

namespace DkLaw.D.B20260042205
open DkLaw

def law : Law :=
  ⟨"B20260042205", "/eli/lta/2026/422", "BEKH",
   "Bekendtgørelse om konvertering af pensionstilsagn i Arbejdsmarkedets Tillægspension afgivet før 1. januar 2026", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260042205
