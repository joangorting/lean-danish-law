import DkLaw.Basic

namespace DkLaw.D.B20060904105
open DkLaw

def law : Law :=
  ⟨"B20060904105", "/eli/retsinfo/2006/9041", "BEKH",
   "Meddelelser fra Søfartsstyrelsen B, kapitel II-1 B(2) konstruktion bygning, inddeling og stabilitet, maskineri og elektriske anlæg, 1. januar 2006", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060904105
