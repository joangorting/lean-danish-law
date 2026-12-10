import DkLaw.Basic

namespace DkLaw.D.B20250018505
open DkLaw

def law : Law :=
  ⟨"B20250018505", "/eli/lta/2025/185", "BEKH",
   "Bekendtgørelse om delegation af kompetence i kapitel 6 a i jernbaneloven til DSB", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250018505
