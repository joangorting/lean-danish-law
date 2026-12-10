import DkLaw.Basic

namespace DkLaw.D.B20251028605
open DkLaw

def law : Law :=
  ⟨"B20251028605", "/eli/retsinfo/2025/10286", "BEKH",
   "Straksregulering nr. 7, 2026 Om vilkår for fiskeri af visse industriarter i Nordsøen, Skagerrak, Kattegat og Østersøen i 2026", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251028605
