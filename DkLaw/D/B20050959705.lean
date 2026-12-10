import DkLaw.Basic

namespace DkLaw.D.B20050959705
open DkLaw

def law : Law :=
  ⟨"B20050959705", "/eli/retsinfo/2005/9597", "BEKH",
   "Bestemmelser om begrænsning af forurening fra luftfartøjer (emissioner) (BL 1-25, 2. udgave)", "BL 1-25, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050959705
