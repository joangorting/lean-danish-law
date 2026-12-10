import DkLaw.Basic

namespace DkLaw.D.A19860025430
open DkLaw

def law : Law :=
  ⟨"A19860025430", "/eli/lta/1986/254", "LOVH",
   "Lov om ophævelse af lov om udskrivning af indkomst- og formueskatten til staten (udskrivningsloven)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19860025430
