import DkLaw.Basic

namespace DkLaw.D.B20010074905
open DkLaw

def law : Law :=
  ⟨"B20010074905", "/eli/lta/2001/749", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser om henlæggelse af beføjelser til Finanstilsynet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010074905
