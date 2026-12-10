import DkLaw.Basic

namespace DkLaw.D.B20010081305
open DkLaw

def law : Law :=
  ⟨"B20010081305", "/eli/lta/2001/813", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om lånerammer for de regionale naturgasselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010081305
