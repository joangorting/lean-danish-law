import DkLaw.Basic

namespace DkLaw.D.B19870029105
open DkLaw

def law : Law :=
  ⟨"B19870029105", "/eli/lta/1987/291", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Forsikringstekniske funktioner vedrørende arbejdsskadeforsikring)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870029105
