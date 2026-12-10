import DkLaw.Basic

namespace DkLaw.D.B20040050205
open DkLaw

def law : Law :=
  ⟨"B20040050205", "/eli/lta/2004/502", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretninger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040050205
