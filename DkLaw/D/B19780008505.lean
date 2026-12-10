import DkLaw.Basic

namespace DkLaw.D.B19780008505
open DkLaw

def law : Law :=
  ⟨"B19780008505", "/eli/lta/1978/85", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende uddannelse af varmemestre)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19780008505
