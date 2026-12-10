import DkLaw.Basic

namespace DkLaw.D.A19722117830
open DkLaw

def law : Law :=
  ⟨"A19722117830", "/eli/lta/1972/21178", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Slutakt med tilhørende erklæringer (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722117830
