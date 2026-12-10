import DkLaw.Basic

namespace DkLaw.D.B20090073105
open DkLaw

def law : Law :=
  ⟨"B20090073105", "/eli/lta/2009/731", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om auktionspligt mv. for torsk", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090073105
