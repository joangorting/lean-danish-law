import DkLaw.Basic

namespace DkLaw.D.B20251028205
open DkLaw

def law : Law :=
  ⟨"B20251028205", "/eli/retsinfo/2025/10282", "BEKH",
   "Straksregulering nr. 3, 2026 Om startvilkår (rationsmængder) for kystfisker-rationsfiskerier pr. 1. januar 2026", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251028205
