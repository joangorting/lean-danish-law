import DkLaw.Basic

namespace DkLaw.D.B20260056705
open DkLaw

def law : Law :=
  ⟨"B20260056705", "/eli/lta/2026/567", "BEKH",
   "Bekendtgørelse om begrænsning af prøvelsen i Miljø- og Fødevareklagenævnet, Planklagenævnet og Energiklagenævnet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260056705
