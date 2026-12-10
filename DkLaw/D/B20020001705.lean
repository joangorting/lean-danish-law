import DkLaw.Basic

namespace DkLaw.D.B20020001705
open DkLaw

def law : Law :=
  ⟨"B20020001705", "/eli/lta/2002/17", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020001705
