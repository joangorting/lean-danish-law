import DkLaw.Basic

namespace DkLaw.D.B20070137505
open DkLaw

def law : Law :=
  ⟨"B20070137505", "/eli/lta/2007/1375", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om efterstillet kapital i fondsmæglerselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070137505
