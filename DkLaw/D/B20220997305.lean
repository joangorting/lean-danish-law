import DkLaw.Basic

namespace DkLaw.D.B20220997305
open DkLaw

def law : Law :=
  ⟨"B20220997305", "/eli/retsinfo/2022/9973", "BEKH",
   "BL 5-12 Bestemmelser om ophævelse af bestemmelser om flyvechefer Udgave 4, 5. september 2022", "BL 5-12, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997305
