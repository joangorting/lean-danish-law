import DkLaw.Basic

namespace DkLaw.D.B19900051805
open DkLaw

def law : Law :=
  ⟨"B19900051805", "/eli/lta/1990/518", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (sager vedrørende vindkraftanlæg på søterritoriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900051805
