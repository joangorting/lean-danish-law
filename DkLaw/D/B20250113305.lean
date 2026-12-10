import DkLaw.Basic

namespace DkLaw.D.B20250113305
open DkLaw

def law : Law :=
  ⟨"B20250113305", "/eli/lta/2025/1133", "BEKH",
   "Bekendtgørelse om anvendelse af Haagerkonventionen af 2007", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250113305
