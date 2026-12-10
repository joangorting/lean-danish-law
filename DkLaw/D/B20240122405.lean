import DkLaw.Basic

namespace DkLaw.D.B20240122405
open DkLaw

def law : Law :=
  ⟨"B20240122405", "/eli/lta/2024/1224", "BEKH",
   "Bekendtgørelse om studiekrav for deltagelse i diagnostik og behandling af dyr og udøvelse af dyrlægegerning for veterinærstuderende ved Københavns Universitet og Aarhus Universitet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240122405
