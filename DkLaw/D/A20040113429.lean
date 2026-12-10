import DkLaw.Basic

namespace DkLaw.D.A20040113429
open DkLaw

def law : Law :=
  ⟨"A20040113429", "/eli/lta/2004/1134", "LBKH",
   "Bekendtgørelse for Færøerne af lov om varemærker", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20040113429
