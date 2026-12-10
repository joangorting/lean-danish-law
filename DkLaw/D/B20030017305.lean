import DkLaw.Basic

namespace DkLaw.D.B20030017305
open DkLaw

def law : Law :=
  ⟨"B20030017305", "/eli/lta/2003/173", "BEKH",
   "Bekendtgørelse om regulering af beløbet i henhold til udlændingelovens § 9, stk. 4, 1. pkt.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030017305
