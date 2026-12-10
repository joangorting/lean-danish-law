import DkLaw.Basic

namespace DkLaw.D.B19740052405
open DkLaw

def law : Law :=
  ⟨"B19740052405", "/eli/lta/1974/524", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende uddannelsen af journalister)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19740052405
