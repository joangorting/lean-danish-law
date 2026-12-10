import DkLaw.Basic

namespace DkLaw.D.B20030075305
open DkLaw

def law : Law :=
  ⟨"B20030075305", "/eli/lta/2003/753", "BEKH",
   "Bekendtgørelse om ikrafttræden for Grønland af bekendtgørelse om lægeundersøgelse af dykkere", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030075305
