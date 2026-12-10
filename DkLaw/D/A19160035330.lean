import DkLaw.Basic

namespace DkLaw.D.A19160035330
open DkLaw

def law : Law :=
  ⟨"A19160035330", "/eli/lta/1916/353", "LOVH",
   "Lov vedrørende Erhvervelse af Indfødsret (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19160035330
