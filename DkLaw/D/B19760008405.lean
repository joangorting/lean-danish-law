import DkLaw.Basic

namespace DkLaw.D.B19760008405
open DkLaw

def law : Law :=
  ⟨"B19760008405", "/eli/lta/1976/84", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende Statstidende)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19760008405
