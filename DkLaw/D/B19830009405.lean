import DkLaw.Basic

namespace DkLaw.D.B19830009405
open DkLaw

def law : Law :=
  ⟨"B19830009405", "/eli/lta/1983/94", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Visse sager vedrørende arkæologisk undersøgelsesvirksomhed og loven om historiske skibsvrag)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19830009405
