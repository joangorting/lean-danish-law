import DkLaw.Basic

namespace DkLaw.D.B20050109405
open DkLaw

def law : Law :=
  ⟨"B20050109405", "/eli/lta/2005/1094", "BEKH",
   "Bekendtgørelse om ophævelse af lov om fødevarer m.m. (fødevareloven) og visse andre love på fødevareområdet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050109405
