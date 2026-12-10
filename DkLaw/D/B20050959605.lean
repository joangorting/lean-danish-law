import DkLaw.Basic

namespace DkLaw.D.B20050959605
open DkLaw

def law : Law :=
  ⟨"B20050959605", "/eli/retsinfo/2005/9596", "BEKH",
   "Bestemmelser om begrænsning af støj fra subsoniske luftfartøjer (BL 1-14, 6. udgave)", "BL 1-14, 6. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050959605
