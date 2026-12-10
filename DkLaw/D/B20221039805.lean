import DkLaw.Basic

namespace DkLaw.D.B20221039805
open DkLaw

def law : Law :=
  ⟨"B20221039805", "/eli/retsinfo/2022/10398", "BEKH",
   "BL 6-05 Bestemmelser om helbredskrav Udgave 6, 16. december 2022", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20221039805
