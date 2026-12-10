import DkLaw.Basic

namespace DkLaw.D.B20090110805
open DkLaw

def law : Law :=
  ⟨"B20090110805", "/eli/lta/2009/1108", "BEKH",
   "Bekendtgørelse om betaling fra 1. januar 2010 for ophold i midlertidige indkvarteringer og opholdssteder", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090110805
