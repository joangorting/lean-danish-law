import DkLaw.Basic

namespace DkLaw.D.B20150051405
open DkLaw

def law : Law :=
  ⟨"B20150051405", "/eli/lta/2015/514", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser, cirkulærer, cirkulæreskrivelser, vejledninger og skrivelser inden for Trafikstyrelsens område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150051405
