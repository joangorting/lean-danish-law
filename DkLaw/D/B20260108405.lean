import DkLaw.Basic

namespace DkLaw.D.B20260108405
open DkLaw

def law : Law :=
  ⟨"B20260108405", "/eli/lta/2026/1084", "BEKH",
   "Bekendtgørelse om fastsættelse af mindre krigsramte områder efter Ukrainesærloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260108405
