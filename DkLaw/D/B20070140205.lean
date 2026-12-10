import DkLaw.Basic

namespace DkLaw.D.B20070140205
open DkLaw

def law : Law :=
  ⟨"B20070140205", "/eli/lta/2007/1402", "BEKH",
   "Bekendtgørelse om regulering af beløbene i henhold til udlændingeloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 14, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070140205
