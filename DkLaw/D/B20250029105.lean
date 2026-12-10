import DkLaw.Basic

namespace DkLaw.D.B20250029105
open DkLaw

def law : Law :=
  ⟨"B20250029105", "/eli/lta/2025/291", "BEKH",
   "Bekendtgørelse om hel eller delvis opbevaring her i landet af personoplysninger, der behandles i nærmere bestemte it-systemer, og som føres for den offentlige forvaltning", "Lokationskravsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250029105
