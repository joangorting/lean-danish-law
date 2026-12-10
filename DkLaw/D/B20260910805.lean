import DkLaw.Basic

namespace DkLaw.D.B20260910805
open DkLaw

def law : Law :=
  ⟨"B20260910805", "/eli/retsinfo/2026/9108", "BEKH",
   "Straksregulering nr. 8, 2026 om vilkår for fiskeri i Østersøen (ICES underområde 22–32) i 2026", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260910805
