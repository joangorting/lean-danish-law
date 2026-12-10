import DkLaw.Basic

namespace DkLaw.D.B20061012505
open DkLaw

def law : Law :=
  ⟨"B20061012505", "/eli/retsinfo/2006/10125", "BEKH",
   "Bestemmelser om virksomheders autorisation til vedligeholdelse af luftfartøjer (BL 2-1, 2. udgave)", "BL 2-1, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20061012505
