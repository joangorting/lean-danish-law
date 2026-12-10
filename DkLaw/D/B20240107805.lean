import DkLaw.Basic

namespace DkLaw.D.B20240107805
open DkLaw

def law : Law :=
  ⟨"B20240107805", "/eli/lta/2024/1078", "BEKH",
   "Bekendtgørelse om fastsættelse af isafgift for 2025", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240107805
