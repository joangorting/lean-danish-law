import DkLaw.Basic

namespace DkLaw.D.B20260936505
open DkLaw

def law : Law :=
  ⟨"B20260936505", "/eli/retsinfo/2026/9365", "BEKH",
   "Straksregulering nr. 17 - 2026 Om fastsættelse af en fangstrejseration for brosme ved udøvelse af fiskeri i Nordsøen i norsk økonomisk zone", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260936505
