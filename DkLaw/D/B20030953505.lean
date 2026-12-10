import DkLaw.Basic

namespace DkLaw.D.B20030953505
open DkLaw

def law : Law :=
  ⟨"B20030953505", "/eli/retsinfo/2003/9535", "BEKH",
   "Bestemmelser om benyttelse af laserlysudstyr til udendørs formål (BL 3-41, 1. udgave)", "BL 3-41, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030953505
