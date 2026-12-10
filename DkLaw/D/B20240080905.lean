import DkLaw.Basic

namespace DkLaw.D.B20240080905
open DkLaw

def law : Law :=
  ⟨"B20240080905", "/eli/lta/2024/809", "BEKH",
   "Bekendtgørelse om anvendelse af regler i bekendtgørelse om kontaktpunkt, VE-tilladelsesprocessen og områder til fremme af VE på tilladelser efter Miljøministeriets regler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240080905
