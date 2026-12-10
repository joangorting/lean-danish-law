import DkLaw.Basic

namespace DkLaw.D.B20251003105
open DkLaw

def law : Law :=
  ⟨"B20251003105", "/eli/retsinfo/2025/10031", "BEKH",
   "BL 7-23 Bestemmelser om automatisk rekordering af kommunikation og data (Udgave 3, 22. oktober 2025)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251003105
