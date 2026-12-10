import DkLaw.Basic

namespace DkLaw.D.B19800061705
open DkLaw

def law : Law :=
  ⟨"B19800061705", "/eli/lta/1980/617", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende lovgivningen om retsafgifter fra ministeriet for skatter og afgifter til justitsministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19800061705
