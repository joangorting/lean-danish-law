import DkLaw.Basic

namespace DkLaw.D.B20110070405
open DkLaw

def law : Law :=
  ⟨"B20110070405", "/eli/lta/2011/704", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indløsning af rabatmærker", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110070405
