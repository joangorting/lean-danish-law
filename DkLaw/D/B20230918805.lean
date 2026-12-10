import DkLaw.Basic

namespace DkLaw.D.B20230918805
open DkLaw

def law : Law :=
  ⟨"B20230918805", "/eli/retsinfo/2023/9188", "BEKH",
   "BL 9-15 Bestemmelser om betaling for benyttelse af lufthavne (Lufthavnstakster) Udgave 5, 13. marts 2023", "BL 9-15, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230918805
