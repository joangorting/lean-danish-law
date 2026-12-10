import DkLaw.Basic

namespace DkLaw.D.B20040101305
open DkLaw

def law : Law :=
  ⟨"B20040101305", "/eli/lta/2004/1013", "BEKH",
   "Bekendtgørelse om ophævelse af 10 direktiver, 1 forskrift og 3 bekendtgørelser inden for metrologi", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040101305
