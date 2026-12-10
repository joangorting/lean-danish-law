import DkLaw.Basic

namespace DkLaw.D.B20220997405
open DkLaw

def law : Law :=
  ⟨"B20220997405", "/eli/retsinfo/2022/9974", "BEKH",
   "BL 5-56 Bestemmelser om ophævelse af bestemmelser om procedurer for indførelse af støjrelaterede driftsrestriktioner i lufthavne Udgave 2, 5. september 2022", "BL 5-56, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997405
