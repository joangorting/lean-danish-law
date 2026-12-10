import DkLaw.Basic

namespace DkLaw.D.A19722117730
open DkLaw

def law : Law :=
  ⟨"A19722117730", "/eli/lta/1972/21177", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Traktat om ændring af visse budgetbestemmelser i traktaterne om oprettelse af De Europæiske Fællesskabe", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722117730
