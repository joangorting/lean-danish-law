import DkLaw.Basic

namespace DkLaw.D.B19871736605
open DkLaw

def law : Law :=
  ⟨"B19871736605", "/eli/retsinfo/1987/17366", "BEKH",
   "Bestemmelser om selvvalg af helikopterflyvepladser", "BL 3-31, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19871736605
