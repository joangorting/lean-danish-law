import DkLaw.Basic

namespace DkLaw.D.B20060909305
open DkLaw

def law : Law :=
  ⟨"B20060909305", "/eli/retsinfo/2006/9093", "BEKH",
   "Meddelelser fra Søfartsstyrelsen A, arbejdsmiljø i skibe, kapitel XI, sikkerhedsarbejde, 1. januar 2006", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060909305
