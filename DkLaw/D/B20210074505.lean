import DkLaw.Basic

namespace DkLaw.D.B20210074505
open DkLaw

def law : Law :=
  ⟨"B20210074505", "/eli/lta/2021/745", "BEKH",
   "Bekendtgørelse om opgørelse af kommunale parkeringsindtægter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210074505
