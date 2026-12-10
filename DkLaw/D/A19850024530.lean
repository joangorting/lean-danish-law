import DkLaw.Basic

namespace DkLaw.D.A19850024530
open DkLaw

def law : Law :=
  ⟨"A19850024530", "/eli/lta/1985/245", "LOVH",
   "Lov om udskrivningsprocenten, reguleringstallet, personfradrag samt skatteloft for 1986 (udskrivningsprocentloven)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19850024530
