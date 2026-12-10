import DkLaw.Basic

namespace DkLaw.D.B19990990405
open DkLaw

def law : Law :=
  ⟨"B19990990405", "/eli/retsinfo/1999/9904", "BEKH",
   "Bestemmelser om flyveklarercertifikat, K-certifikat, BL 6-66 Udgave 3, 16. juni 1999", "BL 6-66",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990990405
