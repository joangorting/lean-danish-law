import DkLaw.Basic

namespace DkLaw.D.B20220997605
open DkLaw

def law : Law :=
  ⟨"B20220997605", "/eli/retsinfo/2022/9976", "BEKH",
   "BL 6-101 Bestemmelser om ophævelse af bestemmelser om lokalflyvningstilladelse, svævefly Udgave 3, 5. september 2022", "BL 6-101, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997605
