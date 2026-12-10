import DkLaw.Basic

namespace DkLaw.D.B20250917105
open DkLaw

def law : Law :=
  ⟨"B20250917105", "/eli/retsinfo/2025/9171", "BEKH",
   "BL 7-22 Bestemmelser om ophævelse af bestemmelser om COM-anlæg (radiokommunikationsanlæg på jorden) Udgave 3, 21. februar 2025", "BL 7-22, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250917105
