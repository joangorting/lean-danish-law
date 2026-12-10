import DkLaw.Basic

namespace DkLaw.D.B19940114605
open DkLaw

def law : Law :=
  ⟨"B19940114605", "/eli/lta/1994/1146", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940114605
