import DkLaw.Basic

namespace DkLaw.D.B19740020505
open DkLaw

def law : Law :=
  ⟨"B19740020505", "/eli/lta/1974/205", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder. (Sager vedrørende visse miljøspørgsmål).", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19740020505
