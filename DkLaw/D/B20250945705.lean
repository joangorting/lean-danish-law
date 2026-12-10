import DkLaw.Basic

namespace DkLaw.D.B20250945705
open DkLaw

def law : Law :=
  ⟨"B20250945705", "/eli/retsinfo/2025/9457", "BEKH",
   "BL 7-100 Bestemmelser der supplerer SERA-forordningen (Udgave 3, 2. juni 2025)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250945705
