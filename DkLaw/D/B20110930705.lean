import DkLaw.Basic

namespace DkLaw.D.B20110930705
open DkLaw

def law : Law :=
  ⟨"B20110930705", "/eli/retsinfo/2011/9307", "BEKH",
   "Bestemmelser om luftdygtighedsbevis og flyvetilladelse samt certificeringskrav og udstyrskrav", "BL 1-12, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110930705
