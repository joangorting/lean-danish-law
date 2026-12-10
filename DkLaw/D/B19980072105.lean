import DkLaw.Basic

namespace DkLaw.D.B19980072105
open DkLaw

def law : Law :=
  ⟨"B19980072105", "/eli/lta/1998/721", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980072105
