import DkLaw.Basic

namespace DkLaw.D.B20120101305
open DkLaw

def law : Law :=
  ⟨"B20120101305", "/eli/lta/2012/1013", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om betegnelse og mærkning af tekstilvarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120101305
