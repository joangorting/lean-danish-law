import DkLaw.Basic

namespace DkLaw.D.B20010004705
open DkLaw

def law : Law :=
  ⟨"B20010004705", "/eli/lta/2001/47", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til læplantning", "Læhegn",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010004705
