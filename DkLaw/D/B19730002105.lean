import DkLaw.Basic

namespace DkLaw.D.B19730002105
open DkLaw

def law : Law :=
  ⟨"B19730002105", "/eli/lta/1973/21", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Visse sager vedrørende løn- og ansættelsesvilkår)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730002105
