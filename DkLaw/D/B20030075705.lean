import DkLaw.Basic

namespace DkLaw.D.B20030075705
open DkLaw

def law : Law :=
  ⟨"B20030075705", "/eli/lta/2003/757", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser på veterinærområdet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030075705
