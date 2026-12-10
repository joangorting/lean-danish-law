import DkLaw.Basic

namespace DkLaw.D.B19921782505
open DkLaw

def law : Law :=
  ⟨"B19921782505", "/eli/retsinfo/1992/17825", "BEKH",
   "Bestemmelser om flyvepladsreglement for Esbjerg Lufthavn", "BL 11-8, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19921782505
