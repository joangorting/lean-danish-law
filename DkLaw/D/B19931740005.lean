import DkLaw.Basic

namespace DkLaw.D.B19931740005
open DkLaw

def law : Law :=
  ⟨"B19931740005", "/eli/retsinfo/1993/17400", "BEKH",
   "Bestemmelser om ikke-erhvervsmæssig flyvning med bemandet varmluftsballon", "BL 9-11, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931740005
