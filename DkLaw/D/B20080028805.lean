import DkLaw.Basic

namespace DkLaw.D.B20080028805
open DkLaw

def law : Law :=
  ⟨"B20080028805", "/eli/lta/2008/288", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om filialer af kreditinstitutter med hjemsted uden for De Europæiske Fællesskaber (realkreditvirksomhed)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080028805
