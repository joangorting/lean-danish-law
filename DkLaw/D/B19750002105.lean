import DkLaw.Basic

namespace DkLaw.D.B19750002105
open DkLaw

def law : Law :=
  ⟨"B19750002105", "/eli/lta/1975/21", "BEKH",
   "Bekendtgørelse om gejstlig betjening af arresthuse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19750002105
