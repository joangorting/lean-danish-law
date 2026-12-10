import DkLaw.Basic

namespace DkLaw.D.B20080926205
open DkLaw

def law : Law :=
  ⟨"B20080926205", "/eli/retsinfo/2008/9262", "BEKH",
   "Bestemmelser om krav til leverandører af lufttrafiktjeneste vedrørende procedurer om misbrug mm. (BL 7-3, 1. udgave)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080926205
