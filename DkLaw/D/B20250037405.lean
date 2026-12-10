import DkLaw.Basic

namespace DkLaw.D.B20250037405
open DkLaw

def law : Law :=
  ⟨"B20250037405", "/eli/lta/2025/374", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250037405
