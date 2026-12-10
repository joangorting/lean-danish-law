import DkLaw.Basic

namespace DkLaw.D.B20251028505
open DkLaw

def law : Law :=
  ⟨"B20251028505", "/eli/retsinfo/2025/10285", "BEKH",
   "Straksregulering nr. 6, 2026 Om forbud af erhvervsmæssig fiskeri af stenbider", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251028505
