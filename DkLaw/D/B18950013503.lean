import DkLaw.Basic

namespace DkLaw.D.B18950013503
open DkLaw

def law : Law :=
  ⟨"B18950013503", "/eli/lta/1895/135", "ANDH",
   "Anordning angaaende Politiets Pligter i Strandingstilfælde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18950013503
