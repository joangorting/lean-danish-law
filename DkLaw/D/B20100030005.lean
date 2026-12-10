import DkLaw.Basic

namespace DkLaw.D.B20100030005
open DkLaw

def law : Law :=
  ⟨"B20100030005", "/eli/lta/2010/300", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ændring af bekendtgørelse om indretning af byggepladser og lignende arbejdssteder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100030005
