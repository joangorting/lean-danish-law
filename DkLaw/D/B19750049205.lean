import DkLaw.Basic

namespace DkLaw.D.B19750049205
open DkLaw

def law : Law :=
  ⟨"B19750049205", "/eli/lta/1975/492", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende loven om farten på Gudenå mellem Silkeborg og Randers)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19750049205
