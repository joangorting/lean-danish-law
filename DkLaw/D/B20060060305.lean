import DkLaw.Basic

namespace DkLaw.D.B20060060305
open DkLaw

def law : Law :=
  ⟨"B20060060305", "/eli/lta/2006/603", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om efterlønsbevis (for medlemmer, der er fyldt 60 år den 1. juli 1999 eller tidligere)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060060305
