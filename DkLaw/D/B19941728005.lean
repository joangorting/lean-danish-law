import DkLaw.Basic

namespace DkLaw.D.B19941728005
open DkLaw

def law : Law :=
  ⟨"B19941728005", "/eli/retsinfo/1994/17280", "BEKH",
   "Bestemmelser om flyvepladsreglement for Sønderborg Lufthavn", "BL 11-10, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19941728005
