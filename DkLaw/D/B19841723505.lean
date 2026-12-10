import DkLaw.Basic

namespace DkLaw.D.B19841723505
open DkLaw

def law : Law :=
  ⟨"B19841723505", "/eli/retsinfo/1984/17235", "BEKH",
   "Bestemmelser om arbejdsaktiviteter på offentlige flyvepladser", "BL 3-12, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19841723505
