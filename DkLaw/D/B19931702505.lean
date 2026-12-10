import DkLaw.Basic

namespace DkLaw.D.B19931702505
open DkLaw

def law : Law :=
  ⟨"B19931702505", "/eli/retsinfo/1993/17025", "BEKH",
   "Bestemmelser om flyvepladsreglement for Vagar Lufthavn", "BL 11-5, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931702505
