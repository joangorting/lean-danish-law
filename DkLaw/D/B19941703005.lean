import DkLaw.Basic

namespace DkLaw.D.B19941703005
open DkLaw

def law : Law :=
  ⟨"B19941703005", "/eli/retsinfo/1994/17030", "BEKH",
   "Bestemmelser om flyvepladsreglement for Thisted Lufthavn", "BL 11-13, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19941703005
