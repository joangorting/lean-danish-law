import DkLaw.Basic

namespace DkLaw.D.B20110054305
open DkLaw

def law : Law :=
  ⟨"B20110054305", "/eli/lta/2011/543", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ændring i styrelsesregler for en række universiteter som følge af sammenlægning med andre forskningsinstitutioner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110054305
