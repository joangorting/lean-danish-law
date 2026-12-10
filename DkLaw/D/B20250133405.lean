import DkLaw.Basic

namespace DkLaw.D.B20250133405
open DkLaw

def law : Law :=
  ⟨"B20250133405", "/eli/lta/2025/1334", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi gældende for 2026", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250133405
