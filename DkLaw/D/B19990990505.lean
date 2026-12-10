import DkLaw.Basic

namespace DkLaw.D.B19990990505
open DkLaw

def law : Law :=
  ⟨"B19990990505", "/eli/retsinfo/1999/9905", "BEKH",
   "Bestemmelser om føring af flyvetid BL 6-04 Udgave 3, 29. januar 1999", "BL 6-04",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990990505
