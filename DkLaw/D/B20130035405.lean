import DkLaw.Basic

namespace DkLaw.D.B20130035405
open DkLaw

def law : Law :=
  ⟨"B20130035405", "/eli/lta/2013/354", "BEKH",
   "Bekendtgørelse om videregivelse af oplysninger om lægemidler fra Sundhedsstyrelsen til Statens Serum Institut", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130035405
