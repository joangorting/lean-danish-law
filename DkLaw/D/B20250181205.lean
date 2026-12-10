import DkLaw.Basic

namespace DkLaw.D.B20250181205
open DkLaw

def law : Law :=
  ⟨"B20250181205", "/eli/lta/2025/1812", "BEKH",
   "Bekendtgørelse om udvalg om kirkegårde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250181205
