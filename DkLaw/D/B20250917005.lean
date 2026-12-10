import DkLaw.Basic

namespace DkLaw.D.B20250917005
open DkLaw

def law : Law :=
  ⟨"B20250917005", "/eli/retsinfo/2025/9170", "BEKH",
   "BL 3-3 Bestemmelser om ophævelse af bestemmelser om NAV-anlæg (radionavigations- og radiolandingsanlæg på jorden) Udgave 6, 21. februar 2025", "BL 3-3, 6. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250917005
