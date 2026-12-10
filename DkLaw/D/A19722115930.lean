import DkLaw.Basic

namespace DkLaw.D.A19722115930
open DkLaw

def law : Law :=
  ⟨"A19722115930", "/eli/lta/1972/21159", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Traktat om oprettelse af Det europæiske økonomiske Fællesskab (EØF-traktaten), herunder konventionen ve", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722115930
