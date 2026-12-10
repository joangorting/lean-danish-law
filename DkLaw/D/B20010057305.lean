import DkLaw.Basic

namespace DkLaw.D.B20010057305
open DkLaw

def law : Law :=
  ⟨"B20010057305", "/eli/lta/2001/573", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010057305
