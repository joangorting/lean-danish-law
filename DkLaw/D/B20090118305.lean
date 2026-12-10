import DkLaw.Basic

namespace DkLaw.D.B20090118305
open DkLaw

def law : Law :=
  ⟨"B20090118305", "/eli/lta/2009/1183", "BEKH",
   "Bekendtgørelse om regulering af beløbene i henhold til udlændingeloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 13, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090118305
