import DkLaw.Basic

namespace DkLaw.D.B20260936805
open DkLaw

def law : Law :=
  ⟨"B20260936805", "/eli/retsinfo/2026/9368", "BEKH",
   "Straksregulering nr. 18 - 2026 Om forhøjelse af kalendermånedrationen for fiskeri af kuller i Skagerrak og Kattegat på FKA-rationsvilkår", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260936805
