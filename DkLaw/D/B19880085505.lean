import DkLaw.Basic

namespace DkLaw.D.B19880085505
open DkLaw

def law : Law :=
  ⟨"B19880085505", "/eli/lta/1988/855", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Visse miljøafgifter)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880085505
