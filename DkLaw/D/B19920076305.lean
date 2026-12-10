import DkLaw.Basic

namespace DkLaw.D.B19920076305
open DkLaw

def law : Law :=
  ⟨"B19920076305", "/eli/lta/1992/763", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (visse sager vedrørende handlingsplanen for et bæredygtigt landbrug)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920076305
