import DkLaw.Basic

namespace DkLaw.D.B20170994005
open DkLaw

def law : Law :=
  ⟨"B20170994005", "/eli/retsinfo/2017/9940", "BEKH",
   "BL 7-1 Bestemmelser om lufttrafikregler Udgave 16", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170994005
