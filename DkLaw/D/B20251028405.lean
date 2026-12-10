import DkLaw.Basic

namespace DkLaw.D.B20251028405
open DkLaw

def law : Law :=
  ⟨"B20251028405", "/eli/retsinfo/2025/10284", "BEKH",
   "Straksregulering nr. 5, 2026 Om vilkår for fiskeri af jomfruhummer i Kattegat for fartøjer uden elektronisk monitoreringssystem", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251028405
