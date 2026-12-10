import DkLaw.Basic

namespace DkLaw.D.B20260942705
open DkLaw

def law : Law :=
  ⟨"B20260942705", "/eli/retsinfo/2026/9427", "BEKH",
   "Straksregulering nr. 20 - 2026", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260942705
