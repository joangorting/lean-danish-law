import DkLaw.Basic

namespace DkLaw.D.B20010084905
open DkLaw

def law : Law :=
  ⟨"B20010084905", "/eli/lta/2001/849", "BEKH",
   "Bekendtgørelse om ophævelse af dele af lov om læhegn og tilskud til læplantning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010084905
