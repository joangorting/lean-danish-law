import DkLaw.Basic

namespace DkLaw.D.B20030070505
open DkLaw

def law : Law :=
  ⟨"B20030070505", "/eli/lta/2003/705", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030070505
