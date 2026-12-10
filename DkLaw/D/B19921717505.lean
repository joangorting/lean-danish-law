import DkLaw.Basic

namespace DkLaw.D.B19921717505
open DkLaw

def law : Law :=
  ⟨"B19921717505", "/eli/retsinfo/1992/17175", "BEKH",
   "Bestemmelser om flyvepladsreglement for Københavns Lufthavn, Roskilde", "BL 11-6, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19921717505
