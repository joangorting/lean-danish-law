import DkLaw.Basic

namespace DkLaw.D.B20250009305
open DkLaw

def law : Law :=
  ⟨"B20250009305", "/eli/lta/2025/93", "BEKH",
   "Bekendtgørelse for Færøerne om berostillelse af behandling af asylsager for udlændinge omfattet af Ukrainesærloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250009305
