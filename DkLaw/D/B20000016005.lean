import DkLaw.Basic

namespace DkLaw.D.B20000016005
open DkLaw

def law : Law :=
  ⟨"B20000016005", "/eli/lta/2000/160", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000016005
