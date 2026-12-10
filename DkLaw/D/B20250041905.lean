import DkLaw.Basic

namespace DkLaw.D.B20250041905
open DkLaw

def law : Law :=
  ⟨"B20250041905", "/eli/lta/2025/419", "BEKH",
   "Bekendtgørelse om dispensation for ugegrænsen for retten til svangerskabsafbrydelse uden tilladelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250041905
