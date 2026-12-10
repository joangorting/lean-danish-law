import DkLaw.Basic

namespace DkLaw.D.B19870075205
open DkLaw

def law : Law :=
  ⟨"B19870075205", "/eli/lta/1987/752", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sikkerheden på det nukleare område)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870075205
