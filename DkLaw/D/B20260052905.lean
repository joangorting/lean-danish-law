import DkLaw.Basic

namespace DkLaw.D.B20260052905
open DkLaw

def law : Law :=
  ⟨"B20260052905", "/eli/lta/2026/529", "BEKH",
   "Bekendtgørelse om grænsen for arbejdende kapital", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260052905
