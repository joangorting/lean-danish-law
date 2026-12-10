import DkLaw.Basic

namespace DkLaw.D.B20210947505
open DkLaw

def law : Law :=
  ⟨"B20210947505", "/eli/retsinfo/2021/9475", "BEKH",
   "BL 3-11 A Bestemmelser om ændring af BL 3-11, Bestemmelser om luftfartsafmærkning af vindmøller, 2. udgave af 28. februar 2014 Udgave 1, 17. juni 2021", "BL 3-11 A",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210947505
