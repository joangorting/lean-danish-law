import DkLaw.Basic

namespace DkLaw.D.B19940065805
open DkLaw

def law : Law :=
  ⟨"B19940065805", "/eli/lta/1994/658", "BEKH",
   "Bekendtgørelse om valutaforhold", "",
   (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940065805
