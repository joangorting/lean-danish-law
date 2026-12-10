import DkLaw.Basic

namespace DkLaw.D.A19260011630
open DkLaw

def law : Law :=
  ⟨"A19260011630", "/eli/lta/1926/116", "LOVH",
   "Lov om Ændringer i Reglerne for Skatteopkrævningen i Købstæderne. (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19260011630
