import DkLaw.Basic

namespace DkLaw.D.B19720047405
open DkLaw

def law : Law :=
  ⟨"B19720047405", "/eli/lta/1972/474", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Grønlands Fiskeriundersøgelser)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720047405
