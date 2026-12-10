import DkLaw.Basic

namespace DkLaw.D.B20020001405
open DkLaw

def law : Law :=
  ⟨"B20020001405", "/eli/lta/2002/14", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om emballage til øl og læskedrikke", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020001405
