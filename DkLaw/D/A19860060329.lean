import DkLaw.Basic

namespace DkLaw.D.A19860060329
open DkLaw

def law : Law :=
  ⟨"A19860060329", "/eli/lta/1986/603", "LBKH",
   "Bekendtgørelse af lov om lenskontrollen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19860060329
