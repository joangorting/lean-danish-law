import DkLaw.Basic

namespace DkLaw.D.A19900072930
open DkLaw

def law : Law :=
  ⟨"A19900072930", "/eli/lta/1990/729", "LOVH",
   "Lov om oprettelse af Færøernes Stift", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19900072930
