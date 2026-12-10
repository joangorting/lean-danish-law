import DkLaw.Basic

namespace DkLaw.D.B20250120905
open DkLaw

def law : Law :=
  ⟨"B20250120905", "/eli/lta/2025/1209", "BEKH",
   "Bekendtgørelse om godkendelse af vedtægt om advokaters pligter med hensyn til behandlingen af betroede midler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250120905
