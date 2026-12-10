import DkLaw.Basic

namespace DkLaw.D.B19930097405
open DkLaw

def law : Law :=
  ⟨"B19930097405", "/eli/lta/1993/974", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (sager vedrørende køre- og hviletidsområdet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930097405
