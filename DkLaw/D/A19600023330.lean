import DkLaw.Basic

namespace DkLaw.D.A19600023330
open DkLaw

def law : Law :=
  ⟨"A19600023330", "/eli/lta/1960/233", "LOVH",
   "Lov om deling af Københavns stift og oprettelse af et nye bispeembede", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19600023330
