import DkLaw.Basic

namespace DkLaw.D.B19931745005
open DkLaw

def law : Law :=
  ⟨"B19931745005", "/eli/retsinfo/1993/17450", "BEKH",
   "Bestemmelser om flyvepladsreglement for Billund Lufthavn", "BL 11-7, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931745005
