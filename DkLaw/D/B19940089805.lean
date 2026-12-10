import DkLaw.Basic

namespace DkLaw.D.B19940089805
open DkLaw

def law : Law :=
  ⟨"B19940089805", "/eli/lta/1994/898", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940089805
