import DkLaw.Basic

namespace DkLaw.D.B19770057705
open DkLaw

def law : Law :=
  ⟨"B19770057705", "/eli/lta/1977/577", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende begunstigelser for mergelselskaber)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19770057705
