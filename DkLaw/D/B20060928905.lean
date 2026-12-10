import DkLaw.Basic

namespace DkLaw.D.B20060928905
open DkLaw

def law : Law :=
  ⟨"B20060928905", "/eli/retsinfo/2006/9289", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod indførsel af visse animalske fødevarer fra dele af Brasilien og Argentina", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060928905
