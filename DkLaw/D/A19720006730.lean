import DkLaw.Basic

namespace DkLaw.D.A19720006730
open DkLaw

def law : Law :=
  ⟨"A19720006730", "/eli/lta/1972/67", "LOVH",
   "Lov om konsulære forbindelser. (* 2) (* 3)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19720006730
