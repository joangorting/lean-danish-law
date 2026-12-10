import DkLaw.Basic

namespace DkLaw.D.A19722114430
open DkLaw

def law : Law :=
  ⟨"A19722114430", "/eli/lta/1972/21144", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Akt vedrørende tiltrædelsesvilkårene og tilpasningerne af traktaterne (Tiltrædelsesakten) Brevveksling ", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722114430
