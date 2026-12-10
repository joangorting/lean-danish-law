import DkLaw.Basic

namespace DkLaw.D.B19941780005
open DkLaw

def law : Law :=
  ⟨"B19941780005", "/eli/retsinfo/1994/17800", "BEKH",
   "Bestemmelser om ændring af BL 3-2", "BL 3-2 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19941780005
