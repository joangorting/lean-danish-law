import DkLaw.Basic

namespace DkLaw.D.B20230161705
open DkLaw

def law : Law :=
  ⟨"B20230161705", "/eli/lta/2023/1617", "BEKH",
   "Bekendtgørelse om videregivelse af oplysninger til og fra Synsregisteret om børn og unge under 18 år med nedsat synsfunktion", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230161705
