import DkLaw.Basic

namespace DkLaw.D.A19910033630
open DkLaw

def law : Law :=
  ⟨"A19910033630", "/eli/lta/1991/336", "LOVH",
   "Lov om forbud mod ophold på og færdsel gennem forsvarets skydeområder og andre militære områder (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19910033630
