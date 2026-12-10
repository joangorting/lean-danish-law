import DkLaw.Basic

namespace DkLaw.D.B20180097005
open DkLaw

def law : Law :=
  ⟨"B20180097005", "/eli/lta/2018/970", "BEKH",
   "Bekendtgørelse om opgørelse og tilbagebetaling af ulovlig statsstøtte, der er uforenelig med det indre marked, i forbindelse med afgift til drikkevandsbeskyttelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180097005
