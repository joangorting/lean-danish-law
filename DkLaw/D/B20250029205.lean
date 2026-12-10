import DkLaw.Basic

namespace DkLaw.D.B20250029205
open DkLaw

def law : Law :=
  ⟨"B20250029205", "/eli/lta/2025/292", "BEKH",
   "Bekendtgørelse for Færøerne om betaling af gebyr for behandling af ansøgning om autorisation som psykolog", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250029205
