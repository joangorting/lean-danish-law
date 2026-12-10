import DkLaw.Basic

namespace DkLaw.D.B19931741005
open DkLaw

def law : Law :=
  ⟨"B19931741005", "/eli/retsinfo/1993/17410", "BEKH",
   "Bestemmelser om ændring af BL 5-3", "BL 5-3 B, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931741005
