import DkLaw.Basic

namespace DkLaw.D.B20060013405
open DkLaw

def law : Law :=
  ⟨"B20060013405", "/eli/lta/2006/134", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidige tilladelser til udøvelse af lokal programvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060013405
