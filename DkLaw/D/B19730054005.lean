import DkLaw.Basic

namespace DkLaw.D.B19730054005
open DkLaw

def law : Law :=
  ⟨"B19730054005", "/eli/lta/1973/540", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Miljøministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730054005
