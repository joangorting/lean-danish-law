import DkLaw.Basic

namespace DkLaw.D.B20060104405
open DkLaw

def law : Law :=
  ⟨"B20060104405", "/eli/lta/2006/1044", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om beregning af dækningsafgift efter kapitel 3 i lov om afgift af chokolade- og sukkervarer m.m.", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060104405
