import DkLaw.Basic

namespace DkLaw.D.B19911765005
open DkLaw

def law : Law :=
  ⟨"B19911765005", "/eli/retsinfo/1991/17650", "BEKH",
   "Bestemmelser om ændring af BL 5-3", "BL 5-3 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19911765005
