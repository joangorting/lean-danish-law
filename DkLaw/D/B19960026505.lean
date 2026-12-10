import DkLaw.Basic

namespace DkLaw.D.B19960026505
open DkLaw

def law : Law :=
  ⟨"B19960026505", "/eli/lta/1996/265", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gebyropkrævning for Forbrugerombudsmandens forhåndsbeskeder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960026505
