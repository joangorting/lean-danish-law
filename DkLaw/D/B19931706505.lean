import DkLaw.Basic

namespace DkLaw.D.B19931706505
open DkLaw

def law : Law :=
  ⟨"B19931706505", "/eli/retsinfo/1993/17065", "BEKH",
   "Bestemmelser om ændring af BL 7-7", "BL 7-7 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931706505
