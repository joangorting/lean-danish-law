import DkLaw.Basic

namespace DkLaw.D.B19710007605
open DkLaw

def law : Law :=
  ⟨"B19710007605", "/eli/lta/1971/76", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Grønlands Fiskeriundersøgelser)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19710007605
