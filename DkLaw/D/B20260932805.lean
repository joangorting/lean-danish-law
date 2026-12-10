import DkLaw.Basic

namespace DkLaw.D.B20260932805
open DkLaw

def law : Law :=
  ⟨"B20260932805", "/eli/retsinfo/2026/9328", "BEKH",
   "Straksregulering nr. 15 - 2026 Om gennemsnitlige afregningspriser for 2025", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260932805
