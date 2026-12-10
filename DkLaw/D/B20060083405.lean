import DkLaw.Basic

namespace DkLaw.D.B20060083405
open DkLaw

def law : Law :=
  ⟨"B20060083405", "/eli/lta/2006/834", "BEKH",
   "Bekendtgørelse om ophævelse af dele af lov om læhegn og tilskud til læplantning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060083405
