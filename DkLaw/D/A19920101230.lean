import DkLaw.Basic

namespace DkLaw.D.A19920101230
open DkLaw

def law : Law :=
  ⟨"A19920101230", "/eli/lta/1992/1012", "LOVH",
   "Lov om ekspropriation på sagsområder, der henhører under Grønlands hjemmestyre", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19920101230
