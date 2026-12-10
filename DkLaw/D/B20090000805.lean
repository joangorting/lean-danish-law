import DkLaw.Basic

namespace DkLaw.D.B20090000805
open DkLaw

def law : Law :=
  ⟨"B20090000805", "/eli/lta/2009/8", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om virus enteritis hos mink", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090000805
