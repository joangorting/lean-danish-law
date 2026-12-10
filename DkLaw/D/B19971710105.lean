import DkLaw.Basic

namespace DkLaw.D.B19971710105
open DkLaw

def law : Law :=
  ⟨"B19971710105", "/eli/retsinfo/1997/17101", "BEKH",
   "Bestemmelser om meddelelsespligt i forbindelse med forvaring, afsætning og overlevering af personer ombord på luftfartøjer", "BL 5-45, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19971710105
