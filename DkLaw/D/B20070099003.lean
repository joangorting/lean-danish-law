import DkLaw.Basic

namespace DkLaw.D.B20070099003
open DkLaw

def law : Law :=
  ⟨"B20070099003", "/eli/lta/2007/990", "ANDH",
   "Anordning om udmøntning af temamønter", "Temamønter med H. C. Andersens eventyr Nattergalen",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070099003
