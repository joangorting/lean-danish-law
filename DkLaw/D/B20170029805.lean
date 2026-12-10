import DkLaw.Basic

namespace DkLaw.D.B20170029805
open DkLaw

def law : Law :=
  ⟨"B20170029805", "/eli/lta/2017/298", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om begrænsning af indsattes ret til at ryge i eget opholdsrum og besøgsrum", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170029805
