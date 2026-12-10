import DkLaw.Basic

namespace DkLaw.D.A20040142730
open DkLaw

def law : Law :=
  ⟨"A20040142730", "/eli/lta/2004/1427", "LOVH",
   "Lov om ophævelse af lov om Dansk Olie og Naturgas A/S m.v. og anlægslov for naturgasforsyning og ændring af lov om etablering og benyttelse af en rørledning til transport af råolie og kondensat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20040142730
