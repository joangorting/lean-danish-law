import DkLaw.Basic

namespace DkLaw.D.B20260053805
open DkLaw

def law : Law :=
  ⟨"B20260053805", "/eli/lta/2026/538", "BEKH",
   "Bekendtgørelse om opgørelse af 12 sammenhængende måneder med kontanthjælp i forbindelse med ferie", "",
   (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260053805
