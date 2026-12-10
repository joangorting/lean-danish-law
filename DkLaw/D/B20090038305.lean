import DkLaw.Basic

namespace DkLaw.D.B20090038305
open DkLaw

def law : Law :=
  ⟨"B20090038305", "/eli/lta/2009/383", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fremstilling af fiskeensilage m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090038305
