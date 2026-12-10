import DkLaw.Basic

namespace DkLaw.D.B20100051205
open DkLaw

def law : Law :=
  ⟨"B20100051205", "/eli/lta/2010/512", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om aromaer m.m., der må anvendes til fødevarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100051205
