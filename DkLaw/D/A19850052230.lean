import DkLaw.Basic

namespace DkLaw.D.A19850052230
open DkLaw

def law : Law :=
  ⟨"A19850052230", "/eli/lta/1985/522", "LOVH",
   "Lov om garantier for lån til skibsfinansiering (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19850052230
