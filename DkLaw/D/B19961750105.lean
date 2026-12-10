import DkLaw.Basic

namespace DkLaw.D.B19961750105
open DkLaw

def law : Law :=
  ⟨"B19961750105", "/eli/retsinfo/1996/17501", "BEKH",
   "Bestemmelser om ændring af BL 5-1", "BL 5-1 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19961750105
