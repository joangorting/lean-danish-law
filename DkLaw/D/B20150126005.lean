import DkLaw.Basic

namespace DkLaw.D.B20150126005
open DkLaw

def law : Law :=
  ⟨"B20150126005", "/eli/lta/2015/1260", "BEKH",
   "Bekendtgørelse om forretningsorden for Det Dyreetiske Råd", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150126005
