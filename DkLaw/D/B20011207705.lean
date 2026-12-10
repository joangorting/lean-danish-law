import DkLaw.Basic

namespace DkLaw.D.B20011207705
open DkLaw

def law : Law :=
  ⟨"B20011207705", "/eli/retsinfo/2001/12077", "BEKH",
   "Bestemmelser om etablering og drift af kontrolorganisation (FCO), der må udføre kontrolmålinger af luftfartsanlæg med luftfartøj m.v.", "BL 8-2, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20011207705
