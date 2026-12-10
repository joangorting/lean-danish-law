import DkLaw.Basic

namespace DkLaw.D.A19970088430
open DkLaw

def law : Law :=
  ⟨"A19970088430", "/eli/lta/1997/884", "LOVH",
   "Lov om ophævelse af lov om Forenings-Registeret", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970088430
