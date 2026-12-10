import DkLaw.Basic

namespace DkLaw.D.B20040126205
open DkLaw

def law : Law :=
  ⟨"B20040126205", "/eli/lta/2004/1262", "BEKH",
   "Bekendtgørelse om regulering af beløbene i henhold til udlændingelovens § 4, stk. 2, § 9, stk. 4, 1. pkt., § 42 b, stk. 2, 4-6, 10 og 12, og § 43 a, stk. 5, nr. 3 og stk. 6, jf. lovbekendtgørelse nr. ", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 12, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040126205
