import DkLaw.Basic

namespace DkLaw.D.B20260039305
open DkLaw

def law : Law :=
  ⟨"B20260039305", "/eli/lta/2026/393", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af højpatogen aviær influenza ved Bandholm i Lolland Kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260039305
