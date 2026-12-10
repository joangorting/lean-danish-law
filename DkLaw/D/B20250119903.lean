import DkLaw.Basic

namespace DkLaw.D.B20250119903
open DkLaw

def law : Law :=
  ⟨"B20250119903", "/eli/lta/2025/1199", "ANDH",
   "Anordning om udmøntning af indenlandsk mønt", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250119903
