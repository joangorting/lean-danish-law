import DkLaw.Basic

namespace DkLaw.D.B20211007005
open DkLaw

def law : Law :=
  ⟨"B20211007005", "/eli/retsinfo/2021/10070", "BEKH",
   "BL 7-101 Bestemmelser der supplerer ATM/ANS-forordningen (1. udgave af 10. december 2021)", "BL 7-101",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20211007005
