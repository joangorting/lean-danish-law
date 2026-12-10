import DkLaw.Basic

namespace DkLaw.D.A19680025230
open DkLaw

def law : Law :=
  ⟨"A19680025230", "/eli/lta/1968/252", "LOVH",
   "Lov om diplomatiske forbindelser. (* 1) (* 2)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19680025230
