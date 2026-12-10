import DkLaw.Basic

namespace DkLaw.D.A19960104930
open DkLaw

def law : Law :=
  ⟨"A19960104930", "/eli/lta/1996/1049", "LOVH",
   "Lov om ophævelse af lov om skoleskibsafgift", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19960104930
