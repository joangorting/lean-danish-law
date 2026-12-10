import DkLaw.Basic

namespace DkLaw.D.B19941727805
open DkLaw

def law : Law :=
  ⟨"B19941727805", "/eli/retsinfo/1994/17278", "BEKH",
   "Bestemmelser om ændring af BL 11-5", "BL 11-5 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19941727805
