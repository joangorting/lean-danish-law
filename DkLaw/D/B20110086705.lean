import DkLaw.Basic

namespace DkLaw.D.B20110086705
open DkLaw

def law : Law :=
  ⟨"B20110086705", "/eli/lta/2011/867", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om vaccination mod bluetongue", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110086705
