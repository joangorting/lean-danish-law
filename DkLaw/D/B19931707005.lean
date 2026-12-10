import DkLaw.Basic

namespace DkLaw.D.B19931707005
open DkLaw

def law : Law :=
  ⟨"B19931707005", "/eli/retsinfo/1993/17070", "BEKH",
   "Bestemmelser om etablering af offentlige VMC-flyvepladser", "BL 3-1, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931707005
