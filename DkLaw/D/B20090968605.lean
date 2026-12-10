import DkLaw.Basic

namespace DkLaw.D.B20090968605
open DkLaw

def law : Law :=
  ⟨"B20090968605", "/eli/retsinfo/2009/9686", "BEKH",
   "Bestemmelser om ændring af BL 2-1, 2. udgave af 6. december 2006, Bestemmelser om virksomheders autorisation til vedligeholdelse af luftfartøjer (BL 2-1 A, 1. udgave)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090968605
