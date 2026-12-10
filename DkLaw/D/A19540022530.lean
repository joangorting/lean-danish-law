import DkLaw.Basic

namespace DkLaw.D.A19540022530
open DkLaw

def law : Law :=
  ⟨"A19540022530", "/eli/lta/1954/225", "LOVH",
   "Lov om ekspropriation i militære øjemed.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19540022530
