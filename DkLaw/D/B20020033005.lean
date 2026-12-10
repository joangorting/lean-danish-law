import DkLaw.Basic

namespace DkLaw.D.B20020033005
open DkLaw

def law : Law :=
  ⟨"B20020033005", "/eli/lta/2002/330", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om begrænsning af støjemissionen fra visse jordarbejdsmaskiner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020033005
