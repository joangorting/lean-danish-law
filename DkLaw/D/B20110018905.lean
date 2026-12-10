import DkLaw.Basic

namespace DkLaw.D.B20110018905
open DkLaw

def law : Law :=
  ⟨"B20110018905", "/eli/lta/2011/189", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse af forretningsorden for rådet vedrørende genanvendelse og mindre forurenende teknologi", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110018905
