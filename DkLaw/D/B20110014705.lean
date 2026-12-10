import DkLaw.Basic

namespace DkLaw.D.B20110014705
open DkLaw

def law : Law :=
  ⟨"B20110014705", "/eli/lta/2011/147", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om skibsfartens betryggelse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110014705
