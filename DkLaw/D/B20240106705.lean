import DkLaw.Basic

namespace DkLaw.D.B20240106705
open DkLaw

def law : Law :=
  ⟨"B20240106705", "/eli/lta/2024/1067", "BEKH",
   "Bekendtgørelse om område nær Thorning, der er åbent for meddelelse af tilladelser til efterforskning og lagring af kuldioxid", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240106705
