import DkLaw.Basic

namespace DkLaw.D.B20070029003
open DkLaw

def law : Law :=
  ⟨"B20070029003", "/eli/lta/2007/290", "ANDH",
   "Anordning om udmøntning af temamønter", "Temamønter med motiv af ekspeditionsskibet Vædderen",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070029003
