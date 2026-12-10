import DkLaw.Basic

namespace DkLaw.D.B20130106103
open DkLaw

def law : Law :=
  ⟨"B20130106103", "/eli/lta/2013/1061", "ANDH",
   "Anordning om udmøntning af temamønter", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130106103
