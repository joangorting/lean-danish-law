import DkLaw.Basic

namespace DkLaw.D.B20060122805
open DkLaw

def law : Law :=
  ⟨"B20060122805", "/eli/lta/2006/1228", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselsloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060122805
