import DkLaw.Basic

namespace DkLaw.D.B20020079705
open DkLaw

def law : Law :=
  ⟨"B20020079705", "/eli/lta/2002/797", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilladelse til forsøg i Sønderjyllands Amtskommune i medfør af lov om planlægning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020079705
