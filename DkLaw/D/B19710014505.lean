import DkLaw.Basic

namespace DkLaw.D.B19710014505
open DkLaw

def law : Law :=
  ⟨"B19710014505", "/eli/lta/1971/145", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (Sager vedrørende skolelægeordningen)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19710014505
