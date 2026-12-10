import DkLaw.Basic

namespace DkLaw.D.B20030108505
open DkLaw

def law : Law :=
  ⟨"B20030108505", "/eli/lta/2003/1085", "BEKH",
   "Bekendtgørelse om regulering af beløbet i henhold til udlændingelovens § 9, stk. 4, 1. pkt., og af beløbet i henhold til udlændingelovens § 11, stk. 5, nr. 3, jf. lovbekendtgørelse nr. 711 af 1. augus", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030108505
