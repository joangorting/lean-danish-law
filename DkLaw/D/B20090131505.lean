import DkLaw.Basic

namespace DkLaw.D.B20090131505
open DkLaw

def law : Law :=
  ⟨"B20090131505", "/eli/lta/2009/1315", "BEKH",
   "Bekendtgørelse om ophævelse af to bekendtgørelser udstedt i medfør af lov om konkurrence- og forbrugerforhold på telemarkedet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090131505
