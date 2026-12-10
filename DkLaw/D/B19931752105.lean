import DkLaw.Basic

namespace DkLaw.D.B19931752105
open DkLaw

def law : Law :=
  ⟨"B19931752105", "/eli/retsinfo/1993/17521", "BEKH",
   "Bestemmelser om ændring af BL 10-5", "BL 10-5 A, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931752105
