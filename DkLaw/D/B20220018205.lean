import DkLaw.Basic

namespace DkLaw.D.B20220018205
open DkLaw

def law : Law :=
  ⟨"B20220018205", "/eli/lta/2022/182", "BEKH",
   "Bekendtgørelse om International Centre for Antimicrobial Resistance Solutions (ICARS) anvendelse af Statens It", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220018205
