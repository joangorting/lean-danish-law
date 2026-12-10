import DkLaw.Basic

namespace DkLaw.D.B19870026105
open DkLaw

def law : Law :=
  ⟨"B19870026105", "/eli/lta/1987/261", "BEKH",
   "Bekendtgørelse om regulering af fiskeri efter torsk ved Svalbard", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870026105
