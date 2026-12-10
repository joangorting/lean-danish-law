import DkLaw.Basic

namespace DkLaw.D.A19970047430
open DkLaw

def law : Law :=
  ⟨"A19970047430", "/eli/lta/1997/474", "LOVH",
   "Lov om ophævelse af lov om tjenestemænd m.fl. i folkeskolen på Færøerne", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970047430
