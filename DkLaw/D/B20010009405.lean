import DkLaw.Basic

namespace DkLaw.D.B20010009405
open DkLaw

def law : Law :=
  ⟨"B20010009405", "/eli/lta/2001/94", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om interventionskøb af oksekød", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010009405
