import DkLaw.Basic

namespace DkLaw.D.A19980101730
open DkLaw

def law : Law :=
  ⟨"A19980101730", "/eli/lta/1998/1017", "LOVH",
   "Lov om ophævelse af lov om voldgift i tvistigheder angående handel med husdyr", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19980101730
