import DkLaw.Basic

namespace DkLaw.D.B20080018505
open DkLaw

def law : Law :=
  ⟨"B20080018505", "/eli/lta/2008/185", "BEKH",
   "Bekendtgørelse om nedlæggelse af Garantifonden for Skibsbygning m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080018505
