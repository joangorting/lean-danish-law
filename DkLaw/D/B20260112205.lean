import DkLaw.Basic

namespace DkLaw.D.B20260112205
open DkLaw

def law : Law :=
  ⟨"B20260112205", "/eli/lta/2026/1122", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om begrænsning af formaldehyd i spånplader, krydsfinerplader og lignende plader, som anvendes i møbler, inventar og lignende", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260112205
