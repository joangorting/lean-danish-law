import DkLaw.Basic

namespace DkLaw.D.B20100060105
open DkLaw

def law : Law :=
  ⟨"B20100060105", "/eli/lta/2010/601", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fakturering af autoreparation", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100060105
