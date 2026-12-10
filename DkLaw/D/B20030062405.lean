import DkLaw.Basic

namespace DkLaw.D.B20030062405
open DkLaw

def law : Law :=
  ⟨"B20030062405", "/eli/lta/2003/624", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kommunal indsamling af madaffald fra storkøkkener", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030062405
