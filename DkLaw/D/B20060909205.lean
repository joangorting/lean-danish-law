import DkLaw.Basic

namespace DkLaw.D.B20060909205
open DkLaw

def law : Law :=
  ⟨"B20060909205", "/eli/retsinfo/2006/9092", "BEKH",
   "Meddelelser fra Søfartsstyrelsen A, arbejdsmiljø i skibe, kapitel A III B(1), fysiske arbejdsmiljøpåvirkninger, 1. januar 2006", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060909205
