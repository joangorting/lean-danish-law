import DkLaw.Basic

namespace DkLaw.D.B20070023105
open DkLaw

def law : Law :=
  ⟨"B20070023105", "/eli/lta/2007/231", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om beregningen af forsørgelsesevnen i familiesammenføringssager og om kommunalbestyrelsens udtalelse om referencens forsørgelsesevne", "",
   (.node .leaf "1" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070023105
