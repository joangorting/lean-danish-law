import DkLaw.Basic

namespace DkLaw.D.B20070015005
open DkLaw

def law : Law :=
  ⟨"B20070015005", "/eli/lta/2007/150", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om koncession for Tele Danmark A/S", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070015005
