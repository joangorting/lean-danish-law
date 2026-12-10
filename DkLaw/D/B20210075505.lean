import DkLaw.Basic

namespace DkLaw.D.B20210075505
open DkLaw

def law : Law :=
  ⟨"B20210075505", "/eli/lta/2021/755", "BEKH",
   "Bekendtgørelse om aftale mellem Danmark og Sverige om grænsetoldsamarbejde vedrørende Øresundsforbindelsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210075505
