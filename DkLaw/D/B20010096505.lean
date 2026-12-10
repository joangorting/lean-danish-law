import DkLaw.Basic

namespace DkLaw.D.B20010096505
open DkLaw

def law : Law :=
  ⟨"B20010096505", "/eli/lta/2001/965", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om et særligt regnskab for forsikringer tegnet efter arbejdsskadeforsikringsloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010096505
