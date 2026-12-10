import DkLaw.Basic

namespace DkLaw.D.B20160150905
open DkLaw

def law : Law :=
  ⟨"B20160150905", "/eli/lta/2016/1509", "BEKH",
   "Lovtidende A 2016 indeholder ingen forskrift med nr. 1509", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160150905
