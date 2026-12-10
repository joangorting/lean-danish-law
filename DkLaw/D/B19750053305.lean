import DkLaw.Basic

namespace DkLaw.D.B19750053305
open DkLaw

def law : Law :=
  ⟨"B19750053305", "/eli/lta/1975/533", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende ligbrænding)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19750053305
