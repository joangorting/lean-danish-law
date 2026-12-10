import DkLaw.Basic

namespace DkLaw.D.B19830038705
open DkLaw

def law : Law :=
  ⟨"B19830038705", "/eli/lta/1983/387", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende sygesikring og alkohol- og narkotikamisbrug)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19830038705
