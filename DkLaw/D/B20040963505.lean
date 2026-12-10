import DkLaw.Basic

namespace DkLaw.D.B20040963505
open DkLaw

def law : Law :=
  ⟨"B20040963505", "/eli/retsinfo/2004/9635", "BEKH",
   "Bestemmelser om certificering, generelt (BL 6-03, 6. udgave)", "BL 6-03, 6. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040963505
