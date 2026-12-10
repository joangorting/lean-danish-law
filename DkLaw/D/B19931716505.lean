import DkLaw.Basic

namespace DkLaw.D.B19931716505
open DkLaw

def law : Law :=
  ⟨"B19931716505", "/eli/retsinfo/1993/17165", "BEKH",
   "Bestemmelser om flyvepladsreglement for Stauning Lufthavn", "BL 11-14, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931716505
