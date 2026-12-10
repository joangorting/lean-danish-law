import DkLaw.Basic

namespace DkLaw.D.B19830044805
open DkLaw

def law : Law :=
  ⟨"B19830044805", "/eli/lta/1983/448", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende statslige hospitaler og sundhedsuddannelser)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19830044805
