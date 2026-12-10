import DkLaw.Basic

namespace DkLaw.D.B20090125305
open DkLaw

def law : Law :=
  ⟨"B20090125305", "/eli/lta/2009/1253", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til certificerede partier af sædekorn og markfrø", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090125305
