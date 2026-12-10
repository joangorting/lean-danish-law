import DkLaw.Basic

namespace DkLaw.D.B19880085405
open DkLaw

def law : Law :=
  ⟨"B19880085405", "/eli/lta/1988/854", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (De under Statsministeriet hørende sager vedrørende Grønland)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880085405
