import DkLaw.Basic

namespace DkLaw.D.B19210040005
open DkLaw

def law : Law :=
  ⟨"B19210040005", "/eli/lta/1921/400", "BEKH",
   "Bekendtgørelse angaaende Embedsforholdet mellem den danske og den tyske Præst i Købstæderne i de sønderjyske Landsdele og for Fordelingen af Embedsforretningerne imellem dem", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19210040005
