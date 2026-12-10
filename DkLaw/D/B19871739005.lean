import DkLaw.Basic

namespace DkLaw.D.B19871739005
open DkLaw

def law : Law :=
  ⟨"B19871739005", "/eli/retsinfo/1987/17390", "BEKH",
   "Bestemmelser om ændring af BL 3-31", "BL 3-31 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19871739005
