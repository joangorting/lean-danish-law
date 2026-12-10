import DkLaw.Basic

namespace DkLaw.D.B20010101205
open DkLaw

def law : Law :=
  ⟨"B20010101205", "/eli/lta/2001/1012", "BEKH",
   "Bekendtgørelse om regulering af beløbet i henhold til udlændingelovens § 11, stk. 5, nr. 3", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010101205
