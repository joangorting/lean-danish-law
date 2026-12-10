import DkLaw.Basic

namespace DkLaw.D.B20250066705
open DkLaw

def law : Law :=
  ⟨"B20250066705", "/eli/lta/2025/667", "BEKH",
   "Bekendtgørelse om læreplan for faget innovation A i de gymnasiale uddannelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250066705
