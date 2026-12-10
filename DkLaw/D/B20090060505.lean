import DkLaw.Basic

namespace DkLaw.D.B20090060505
open DkLaw

def law : Law :=
  ⟨"B20090060505", "/eli/lta/2009/605", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til projekter vedrørende forarbejdning og afsætning af fisk, fiskerivarer og akvakulturprodukter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090060505
