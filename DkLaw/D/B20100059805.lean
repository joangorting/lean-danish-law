import DkLaw.Basic

namespace DkLaw.D.B20100059805
open DkLaw

def law : Law :=
  ⟨"B20100059805", "/eli/lta/2010/598", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fakturering af malerarbejde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100059805
