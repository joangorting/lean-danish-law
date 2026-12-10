import DkLaw.Basic

namespace DkLaw.D.B20220997005
open DkLaw

def law : Law :=
  ⟨"B20220997005", "/eli/retsinfo/2022/9970", "BEKH",
   "BL 1-8 Bestemmelser om ophævelse af bestemmelser for selskabsflyvehåndbøger Udgave 2, 5. september 2022", "BL 1-8, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997005
