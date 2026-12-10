import DkLaw.Basic

namespace DkLaw.D.B20060100705
open DkLaw

def law : Law :=
  ⟨"B20060100705", "/eli/lta/2006/1007", "BEKH",
   "Bekendtgørelse om trafikselskabers indberetning af data til Trafikstyrelsens landsdækkende database om offentlig servicetrafik", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060100705
