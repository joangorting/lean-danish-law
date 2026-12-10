import DkLaw.Basic

namespace DkLaw.D.B20060909505
open DkLaw

def law : Law :=
  ⟨"B20060909505", "/eli/retsinfo/2006/9095", "BEKH",
   "Bestemmelser om faldskærmsudspring (BL 9-1, Udgave 10, 19. januar 2006)", "BL 9-1, 10. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060909505
