import DkLaw.Basic

namespace DkLaw.D.B20260050905
open DkLaw

def law : Law :=
  ⟨"B20260050905", "/eli/lta/2026/509", "BEKH",
   "Bekendtgørelse om delegation af socialministerens bemyndigelser til at fastsætte regler om finansiering af en række ydelser og tilbud på socialområdet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260050905
