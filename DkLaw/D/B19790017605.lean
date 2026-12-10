import DkLaw.Basic

namespace DkLaw.D.B19790017605
open DkLaw

def law : Law :=
  ⟨"B19790017605", "/eli/lta/1979/176", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende lovgivningen om kontinentalsoklen)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790017605
