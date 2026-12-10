import DkLaw.Basic

namespace DkLaw.D.B20050128905
open DkLaw

def law : Law :=
  ⟨"B20050128905", "/eli/lta/2005/1289", "BEKH",
   "Bekendtgørelse om afskrivning på ejendomme med hjemfaldsforpligtelse m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050128905
