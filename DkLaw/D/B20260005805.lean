import DkLaw.Basic

namespace DkLaw.D.B20260005805
open DkLaw

def law : Law :=
  ⟨"B20260005805", "/eli/lta/2026/58", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ret til samtale med sundhedskoordinator og koordinerende sagsbehandler for personer i ressourceforløb", "",
   (.node .leaf "1" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260005805
