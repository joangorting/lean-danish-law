import DkLaw.Basic

namespace DkLaw.D.B20260102105
open DkLaw

def law : Law :=
  ⟨"B20260102105", "/eli/lta/2026/1021", "BEKH",
   "Bekendtgørelse om opreguleringsprocenten for personlig indkomst til brug for beregning af individuel boligstøtte for 2027", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260102105
