import DkLaw.Basic

namespace DkLaw.D.B20110122805
open DkLaw

def law : Law :=
  ⟨"B20110122805", "/eli/lta/2011/1228", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overvågning af avls- og opformeringsbesætninger for svinepest", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110122805
