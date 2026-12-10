import DkLaw.Basic

namespace DkLaw.D.B20060140505
open DkLaw

def law : Law :=
  ⟨"B20060140505", "/eli/lta/2006/1405", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overgangsydelse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060140505
