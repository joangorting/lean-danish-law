import DkLaw.Basic

namespace DkLaw.D.A19722117530
open DkLaw

def law : Law :=
  ⟨"A19722117530", "/eli/lta/1972/21175", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Konvention, som ændrer Traktaten om oprettelse af Det europæiske økonomiske Fællesskab med henblik på a", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722117530
