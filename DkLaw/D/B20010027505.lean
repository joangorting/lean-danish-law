import DkLaw.Basic

namespace DkLaw.D.B20010027505
open DkLaw

def law : Law :=
  ⟨"B20010027505", "/eli/lta/2001/275", "BEKH",
   "Bekendtgørelse om regler for anmeldelse af arbejdsulykker, kortvarige skadelige påvirkninger og pludselige løfteskader i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010027505
