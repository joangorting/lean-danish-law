import DkLaw.Basic

namespace DkLaw.D.B19710045805
open DkLaw

def law : Law :=
  ⟨"B19710045805", "/eli/lta/1971/458", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (økonomi- og budgetministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19710045805
