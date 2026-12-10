import DkLaw.Basic

namespace DkLaw.D.B19971720505
open DkLaw

def law : Law :=
  ⟨"B19971720505", "/eli/retsinfo/1997/17205", "BEKH",
   "Bestemmelser om koncession til erhvervsmæssig luftfart med lette luftfartøjer", "BL 10-3",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19971720505
