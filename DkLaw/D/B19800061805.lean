import DkLaw.Basic

namespace DkLaw.D.B19800061805
open DkLaw

def law : Law :=
  ⟨"B19800061805", "/eli/lta/1980/618", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende ethanol fra industriministeriet til landbrugsministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19800061805
