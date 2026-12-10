import DkLaw.Basic

namespace DkLaw.D.B19951715005
open DkLaw

def law : Law :=
  ⟨"B19951715005", "/eli/retsinfo/1995/17150", "BEKH",
   "Bestemmelser om ultralette gyroplaner", "BL 9-12, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19951715005
