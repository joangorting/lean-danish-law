import DkLaw.Basic

namespace DkLaw.D.B20090065405
open DkLaw

def law : Law :=
  ⟨"B20090065405", "/eli/lta/2009/654", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Læs Ind-service", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090065405
