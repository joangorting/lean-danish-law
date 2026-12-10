import DkLaw.Basic

namespace DkLaw.D.B19760003505
open DkLaw

def law : Law :=
  ⟨"B19760003505", "/eli/lta/1976/35", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder. (Sager vedrørende atomenergi m.v.)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19760003505
