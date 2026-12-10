import DkLaw.Basic

namespace DkLaw.D.B19840062505
open DkLaw

def law : Law :=
  ⟨"B19840062505", "/eli/lta/1984/625", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende møntvæsenet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19840062505
