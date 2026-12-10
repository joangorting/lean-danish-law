import DkLaw.Basic

namespace DkLaw.D.B20240942105
open DkLaw

def law : Law :=
  ⟨"B20240942105", "/eli/retsinfo/2024/9421", "BEKH",
   "BL 3-11 B Bestemmelser om ændring af BL 3-11, Bestemmelser om luftfartsafmærkning af vindmøller, 2. udgave af 28. februar 2014 Udgave 1, 20. juni 2024", "BL 3-11 B, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240942105
