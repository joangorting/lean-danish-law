import DkLaw.Basic

namespace DkLaw.D.B20090089705
open DkLaw

def law : Law :=
  ⟨"B20090089705", "/eli/lta/2009/897", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser om lokalradiovirksomhed og om ikke-kommercielt tv i MUX 1", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090089705
