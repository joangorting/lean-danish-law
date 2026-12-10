import DkLaw.Basic

namespace DkLaw.D.A19500015630
open DkLaw

def law : Law :=
  ⟨"A19500015630", "/eli/lta/1950/156", "LOVH",
   "Normeringslov for finansåret 1950-51", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19500015630
