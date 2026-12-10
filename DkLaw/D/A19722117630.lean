import DkLaw.Basic

namespace DkLaw.D.A19722117630
open DkLaw

def law : Law :=
  ⟨"A19722117630", "/eli/lta/1972/21176", "LOVH",
   "Lov om Danmarks tiltrædelse af De Europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Traktat om oprettelse af et fælles Råd og en fælles Kommission for De Europæiske Fællesskaber og tilhør", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722117630
