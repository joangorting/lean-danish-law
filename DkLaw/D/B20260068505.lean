import DkLaw.Basic

namespace DkLaw.D.B20260068505
open DkLaw

def law : Law :=
  ⟨"B20260068505", "/eli/lta/2026/685", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sundhedsklynger, sundhedssamarbejdsudvalg, sundhedsaftaler, patientinddragelsesudvalg og praksisplan for almen praksis", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260068505
