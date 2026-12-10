import DkLaw.Basic

namespace DkLaw.D.B19530019803
open DkLaw

def law : Law :=
  ⟨"B19530019803", "/eli/lta/1953/198", "ANDH",
   "Anordning om adgang til i visse tilfælde at afholde dåb og altergang m.v. andetsteds end i kirken", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19530019803
