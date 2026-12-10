import DkLaw.Basic

namespace DkLaw.D.B20250148905
open DkLaw

def law : Law :=
  ⟨"B20250148905", "/eli/lta/2025/1489", "BEKH",
   "Bekendtgørelse om størrelsen pr. 1. januar 2026 af bidrag til Lønmodtagernes Fond for Tilgodehavende Feriemidler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250148905
