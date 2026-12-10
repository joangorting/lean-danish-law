import DkLaw.Basic

namespace DkLaw.D.B20260040805
open DkLaw

def law : Law :=
  ⟨"B20260040805", "/eli/lta/2026/408", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ændring af bekendtgørelse om fund af højpatogen aviær influenza ved Glumsø i Næstved Kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260040805
