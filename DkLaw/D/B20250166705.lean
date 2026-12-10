import DkLaw.Basic

namespace DkLaw.D.B20250166705
open DkLaw

def law : Law :=
  ⟨"B20250166705", "/eli/lta/2025/1667", "BEKH",
   "Bekendtgørelse om vandområdedistrikter og hovedvandoplande", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250166705
