import DkLaw.Basic

namespace DkLaw.D.B20050904705
open DkLaw

def law : Law :=
  ⟨"B20050904705", "/eli/retsinfo/2005/9047", "BEKH",
   "Bestemmelser om generelle operationelle krav vedrørende luftfartøjers udstyr og instrumenter (BL 5-25, 1. udgave)", "BL 5-25, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050904705
