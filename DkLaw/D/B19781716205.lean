import DkLaw.Basic

namespace DkLaw.D.B19781716205
open DkLaw

def law : Law :=
  ⟨"B19781716205", "/eli/retsinfo/1978/17162", "BEKH",
   "Bestemmelser om landbrugsflyvningsbevis", "BL 6-46, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19781716205
