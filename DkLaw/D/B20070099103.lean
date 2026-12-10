import DkLaw.Basic

namespace DkLaw.D.B20070099103
open DkLaw

def law : Law :=
  ⟨"B20070099103", "/eli/lta/2007/991", "ANDH",
   "Anordning om udmøntning af temamønter", "Temamønter med motiv af Fregatten Jylland",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070099103
