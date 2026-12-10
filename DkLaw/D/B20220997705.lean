import DkLaw.Basic

namespace DkLaw.D.B20220997705
open DkLaw

def law : Law :=
  ⟨"B20220997705", "/eli/retsinfo/2022/9977", "BEKH",
   "BL 6-102 Bestemmelser om ophævelse af bestemmelser om svæveflyvercertifikat, S-certifikat Udgave 4, 5. september", "BL 6-102, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997705
