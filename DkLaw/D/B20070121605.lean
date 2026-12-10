import DkLaw.Basic

namespace DkLaw.D.B20070121605
open DkLaw

def law : Law :=
  ⟨"B20070121605", "/eli/lta/2007/1216", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om god værdipapirhandelsskik", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070121605
