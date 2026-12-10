import DkLaw.Basic

namespace DkLaw.D.B20140114005
open DkLaw

def law : Law :=
  ⟨"B20140114005", "/eli/lta/2014/1140", "BEKH",
   "Bekendtgørelse om ophævelse af lov om Centre for Videregående Uddannelse og andre selvejende institutioner for videregående uddannelser m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140114005
