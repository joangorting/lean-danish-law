import DkLaw.Basic

namespace DkLaw.D.B20260973805
open DkLaw

def law : Law :=
  ⟨"B20260973805", "/eli/retsinfo/2026/9738", "BEKH",
   "Straksregulering nr. 21 - 2026 Om fastsættelse af en fangsrejseration for lange i norsk zone i Nordsøen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260973805
