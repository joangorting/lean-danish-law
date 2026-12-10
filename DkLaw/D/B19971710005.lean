import DkLaw.Basic

namespace DkLaw.D.B19971710005
open DkLaw

def law : Law :=
  ⟨"B19971710005", "/eli/retsinfo/1997/17100", "BEKH",
   "Bestemmelser om anvendelse af geografiske koordinater", "BL 3-38, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19971710005
