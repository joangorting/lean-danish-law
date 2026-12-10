import DkLaw.Basic

namespace DkLaw.D.B19850064505
open DkLaw

def law : Law :=
  ⟨"B19850064505", "/eli/lta/1985/645", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Danmarks hus i Paris)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19850064505
