import DkLaw.Basic

namespace DkLaw.D.B20251019305
open DkLaw

def law : Law :=
  ⟨"B20251019305", "/eli/retsinfo/2025/10193", "BEKH",
   "BL 3-1 A Bestemmelser om ændring af BL 3-1, Bestemmelser om etablering af offentlige VMC-flyvepladser Udgave 1, 2. december 2025", "BL 3-1 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251019305
