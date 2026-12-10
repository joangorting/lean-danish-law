import DkLaw.Basic

namespace DkLaw.D.B20020090103
open DkLaw

def law : Law :=
  ⟨"B20020090103", "/eli/lta/2002/901", "ANDH",
   "Anordning om udmøntning af temamønter", "",
   (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020090103
