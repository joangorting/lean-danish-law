import DkLaw.Basic

namespace DkLaw.D.B20110043303
open DkLaw

def law : Law :=
  ⟨"B20110043303", "/eli/lta/2011/433", "ANDH",
   "Anordning om udmøntning af temamønter", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110043303
