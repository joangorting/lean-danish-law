import DkLaw.Basic

namespace DkLaw.D.B20040056205
open DkLaw

def law : Law :=
  ⟨"B20040056205", "/eli/lta/2004/562", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om støtte til forsøg med bedriftssundhedstjeneste", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040056205
