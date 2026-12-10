import DkLaw.Basic

namespace DkLaw.D.B20011207605
open DkLaw

def law : Law :=
  ⟨"B20011207605", "/eli/retsinfo/2001/12076", "BEKH",
   "Bestemmelser om kontrolmåling af luftfartsanlæg m.m. fra luften m.v.", "BL 8-1, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20011207605
