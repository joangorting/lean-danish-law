import DkLaw.Basic

namespace DkLaw.D.B19831722305
open DkLaw

def law : Law :=
  ⟨"B19831722305", "/eli/retsinfo/1983/17223", "BEKH",
   "Bestemmelser om civil overlydsflyvning", "BL 5-39, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19831722305
