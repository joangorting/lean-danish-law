import DkLaw.Basic

namespace DkLaw.D.B20060006505
open DkLaw

def law : Law :=
  ⟨"B20060006505", "/eli/lta/2006/65", "BEKH",
   "Bekendtgørelse om præparater og undersøgelser m.v. ved Statens Serum Institut", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060006505
