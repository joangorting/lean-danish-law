import DkLaw.Basic

namespace DkLaw.D.B19900074505
open DkLaw

def law : Law :=
  ⟨"B19900074505", "/eli/lta/1990/745", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (visse sager vedrørende offentlige indkøb)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900074505
