import DkLaw.Basic

namespace DkLaw.D.B20010008305
open DkLaw

def law : Law :=
  ⟨"B20010008305", "/eli/lta/2001/83", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010008305
