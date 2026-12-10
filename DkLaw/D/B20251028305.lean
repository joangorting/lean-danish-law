import DkLaw.Basic

namespace DkLaw.D.B20251028305
open DkLaw

def law : Law :=
  ⟨"B20251028305", "/eli/retsinfo/2025/10283", "BEKH",
   "Straksregulering nr. 4, 2026 Om startvilkår (rationsmængder) for FKA-rations-fiskerier pr. 1. januar 2026", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251028305
