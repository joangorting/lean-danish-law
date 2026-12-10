import DkLaw.Basic

namespace DkLaw.D.B20050110905
open DkLaw

def law : Law :=
  ⟨"B20050110905", "/eli/lta/2005/1109", "BEKH",
   "Bekendtgørelse om militære myndigheders adgang til at foretage uopsættelige efterforskningsskridt i tilfælde, hvor auditørens afgørelse ikke kan indhentes", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050110905
