import DkLaw.Basic

namespace DkLaw.D.B20120136505
open DkLaw

def law : Law :=
  ⟨"B20120136505", "/eli/lta/2012/1365", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anvendelse af standarder ved offentlige indkøb af informationsteknologi og ved fastsættelse af visse tekniske forskrifter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120136505
