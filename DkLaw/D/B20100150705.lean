import DkLaw.Basic

namespace DkLaw.D.B20100150705
open DkLaw

def law : Law :=
  ⟨"B20100150705", "/eli/lta/2010/1507", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om visse bestemmelser udstedt i medfør af lov om visse havanlæg og lov om arbejdsmiljø, der med visse ændringer finder anvendelse i medfør af offshoresikk", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100150705
