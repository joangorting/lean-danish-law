import DkLaw.Basic

namespace DkLaw.D.B20050083203
open DkLaw

def law : Law :=
  ⟨"B20050083203", "/eli/lta/2005/832", "ANDH",
   "Anordning om udmøntning af temamønter", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050083203
