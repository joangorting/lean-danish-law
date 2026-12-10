import DkLaw.Basic

namespace DkLaw.D.B20060107705
open DkLaw

def law : Law :=
  ⟨"B20060107705", "/eli/lta/2006/1077", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidigt stop for fiskeri i Mariager Fjord", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060107705
