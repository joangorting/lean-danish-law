import DkLaw.Basic

namespace DkLaw.D.B19921701105
open DkLaw

def law : Law :=
  ⟨"B19921701105", "/eli/retsinfo/1992/17011", "BEKH",
   "Bestemmelser om flyvepladsreglement for Rønne Lufthavn", "BL 11-4, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19921701105
