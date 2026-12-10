import DkLaw.Basic

namespace DkLaw.D.B20100025505
open DkLaw

def law : Law :=
  ⟨"B20100025505", "/eli/lta/2010/255", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om energieffektivitetskrav for forkoblinger til lysstofbelysning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100025505
