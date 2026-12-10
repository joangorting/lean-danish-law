import DkLaw.Basic

namespace DkLaw.D.B19950940605
open DkLaw

def law : Law :=
  ⟨"B19950940605", "/eli/retsinfo/1995/9406", "BEKH",
   "Bestemmelser om brand- og redningstjeneste", "BL 3-9, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950940605
