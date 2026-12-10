import DkLaw.Basic

namespace DkLaw.D.B20030102105
open DkLaw

def law : Law :=
  ⟨"B20030102105", "/eli/lta/2003/1021", "BEKH",
   "Bekendtgørelse om ophævelse af lov om Forskningscentret ved Hørsholm.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030102105
