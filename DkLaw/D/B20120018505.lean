import DkLaw.Basic

namespace DkLaw.D.B20120018505
open DkLaw

def law : Law :=
  ⟨"B20120018505", "/eli/lta/2012/185", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kombinationsforsikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120018505
