import DkLaw.Basic

namespace DkLaw.D.B20060120205
open DkLaw

def law : Law :=
  ⟨"B20060120205", "/eli/lta/2006/1202", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ekspropriation til vandforsyningsanlæg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060120205
