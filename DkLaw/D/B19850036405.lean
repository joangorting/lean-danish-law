import DkLaw.Basic

namespace DkLaw.D.B19850036405
open DkLaw

def law : Law :=
  ⟨"B19850036405", "/eli/lta/1985/364", "BEKH",
   "Bekendtgørelse om ydelse af overgangsgodtgørelse for blød hvede og brødrug på lager ved udgangen af høståret", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19850036405
