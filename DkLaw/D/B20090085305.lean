import DkLaw.Basic

namespace DkLaw.D.B20090085305
open DkLaw

def law : Law :=
  ⟨"B20090085305", "/eli/lta/2009/853", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser på Miljøministeriets område", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090085305
