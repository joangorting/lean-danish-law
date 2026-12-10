import DkLaw.Basic

namespace DkLaw.D.B20260119105
open DkLaw

def law : Law :=
  ⟨"B20260119105", "/eli/lta/2026/1191", "BEKH",
   "Bekendtgørelse om sammensætning af det nationale råd for lægers videreuddannelse", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260119105
