import DkLaw.Basic

namespace DkLaw.D.B19880019805
open DkLaw

def law : Law :=
  ⟨"B19880019805", "/eli/lta/1988/198", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende skorstensfejere)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880019805
