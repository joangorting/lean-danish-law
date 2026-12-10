import DkLaw.Basic

namespace DkLaw.D.B19990908405
open DkLaw

def law : Law :=
  ⟨"B19990908405", "/eli/retsinfo/1998/9084", "BEKH",
   "Bestemmelser om flyvepladsreglement for Aarhus Lufthavn", "BL 11-9, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990908405
