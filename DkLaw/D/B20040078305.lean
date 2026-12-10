import DkLaw.Basic

namespace DkLaw.D.B20040078305
open DkLaw

def law : Law :=
  ⟨"B20040078305", "/eli/lta/2004/783", "BEKH",
   "Bekendtgørelse for Færøerne om fravigelse af bopælskrav i bank- og sparekasseloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040078305
