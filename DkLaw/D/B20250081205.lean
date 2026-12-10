import DkLaw.Basic

namespace DkLaw.D.B20250081205
open DkLaw

def law : Law :=
  ⟨"B20250081205", "/eli/lta/2025/812", "BEKH",
   "Bekendtgørelse om kompetent myndighed i henhold til forordning om indførsel og import af kulturgenstande", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250081205
