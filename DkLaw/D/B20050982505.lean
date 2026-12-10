import DkLaw.Basic

namespace DkLaw.D.B20050982505
open DkLaw

def law : Law :=
  ⟨"B20050982505", "/eli/retsinfo/2005/9825", "BEKH",
   "Meddelelse E fra Søfartsstyrelsen, Kapitel XXV, Forebyggelse mod forurening med affald fra skibe af 1. maj 2005", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050982505
