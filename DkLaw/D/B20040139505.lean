import DkLaw.Basic

namespace DkLaw.D.B20040139505
open DkLaw

def law : Law :=
  ⟨"B20040139505", "/eli/lta/2004/1395", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ikrafttræden af lov om ændring af lov om andelsboligforeninger og andre boligfællesskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040139505
