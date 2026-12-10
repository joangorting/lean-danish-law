import DkLaw.Basic

namespace DkLaw.D.B20060142905
open DkLaw

def law : Law :=
  ⟨"B20060142905", "/eli/lta/2006/1429", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anvendelse af fodertyper ved opdræt af fisk i fersk- og saltvand", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060142905
