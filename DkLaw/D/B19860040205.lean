import DkLaw.Basic

namespace DkLaw.D.B19860040205
open DkLaw

def law : Law :=
  ⟨"B19860040205", "/eli/lta/1986/402", "BEKH",
   "Bekendtgørelse om ophævelse af par. 2, stk. 2 i lov om forsikringsvirksomhed (Anvendelse af lov om forsikringsvirksomhed på Statsanstalten for Livsforsikring)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860040205
