import DkLaw.Basic

namespace DkLaw.D.B20100142005
open DkLaw

def law : Law :=
  ⟨"B20100142005", "/eli/lta/2010/1420", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sikkerhedsstillelse efter udlændingelovens § 4, stk. 2, i forbindelse med udstedelse af visum og om betaling af beløb, der er forfaldet til betaling ef", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100142005
