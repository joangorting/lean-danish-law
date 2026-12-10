import DkLaw.Basic

namespace DkLaw.D.B20080082803
open DkLaw

def law : Law :=
  ⟨"B20080082803", "/eli/lta/2008/828", "ANDH",
   "Anordning om udmøntning af temamønter", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080082803
