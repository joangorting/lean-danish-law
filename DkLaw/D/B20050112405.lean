import DkLaw.Basic

namespace DkLaw.D.B20050112405
open DkLaw

def law : Law :=
  ⟨"B20050112405", "/eli/lta/2005/1124", "BEKH",
   "Bekendtgørelse om regulering af beløbene i henhold til udlændingelovens § 4, stk. 2, § 9, stk. 4, 1. pkt., § 42 a, stk. 12, § 42 b, stk. 2, 4-6, 10 og 12, og 43 a, stk. 5, nr. 3 og stk. 6, jf. lovbeke", "",
   (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 13, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050112405
