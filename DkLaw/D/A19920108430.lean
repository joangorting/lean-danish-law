import DkLaw.Basic

namespace DkLaw.D.A19920108430
open DkLaw

def law : Law :=
  ⟨"A19920108430", "/eli/lta/1992/1084", "LOVH",
   "Lov om apotekernes bruttoavance i 1993", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19920108430
