import DkLaw.Basic

namespace DkLaw.D.B20070153005
open DkLaw

def law : Law :=
  ⟨"B20070153005", "/eli/lta/2007/1530", "BEKH",
   "Bekendtgørelse om ophævelse af 5 bekendtgørelser, 10 direktiver og 2 forskrifter inden for metrologi", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070153005
