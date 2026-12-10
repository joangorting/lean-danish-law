import DkLaw.Basic

namespace DkLaw.D.B20250061205
open DkLaw

def law : Law :=
  ⟨"B20250061205", "/eli/lta/2025/612", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens gennemførelsesafgørelse om det europæiske register over godkendte typer af jernbanekøretøjer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250061205
