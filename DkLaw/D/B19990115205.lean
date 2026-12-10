import DkLaw.Basic

namespace DkLaw.D.B19990115205
open DkLaw

def law : Law :=
  ⟨"B19990115205", "/eli/lta/1999/1152", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990115205
