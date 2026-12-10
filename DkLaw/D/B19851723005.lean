import DkLaw.Basic

namespace DkLaw.D.B19851723005
open DkLaw

def law : Law :=
  ⟨"B19851723005", "/eli/retsinfo/1985/17230", "BEKH",
   "Bestemmelser om bilag 1 til BL 7-serien. Særligt følsomme naturområder", "BL 7-16, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19851723005
