import DkLaw.Basic

namespace DkLaw.D.B20140142205
open DkLaw

def law : Law :=
  ⟨"B20140142205", "/eli/lta/2014/1422", "BEKH",
   "Lovtidende A 2014 indeholder ingen forskrift med nr. 1422", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140142205
