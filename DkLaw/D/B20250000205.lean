import DkLaw.Basic

namespace DkLaw.D.B20250000205
open DkLaw

def law : Law :=
  ⟨"B20250000205", "/eli/lta/2025/2", "BEKH",
   "Bekendtgørelse om visse kystnære områder i Danmark, der er åbne for meddelelse af tilladelser til efterforskning og lagring af kuldioxid", "Nearshore-udbudsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250000205
