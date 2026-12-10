import DkLaw.Basic

namespace DkLaw.D.B20250915005
open DkLaw

def law : Law :=
  ⟨"B20250915005", "/eli/retsinfo/2025/9150", "BEKH",
   "BL 7-14 Bestemmelser om procedurer for tale-radiokommunikation (Udgave 12, 24. februar 2025)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250915005
