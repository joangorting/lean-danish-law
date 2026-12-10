import DkLaw.Basic

namespace DkLaw.D.B19990990205
open DkLaw

def law : Law :=
  ⟨"B19990990205", "/eli/retsinfo/1999/9902", "BEKH",
   "Bestemmelser om generelle krav til støjemission ved start og landing med subsoniske jetflyvemaskiner", "BL 5-42",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990990205
