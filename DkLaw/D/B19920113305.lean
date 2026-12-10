import DkLaw.Basic

namespace DkLaw.D.B19920113305
open DkLaw

def law : Law :=
  ⟨"B19920113305", "/eli/lta/1992/1133", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Kalø Gods)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920113305
