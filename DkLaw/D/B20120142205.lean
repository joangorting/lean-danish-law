import DkLaw.Basic

namespace DkLaw.D.B20120142205
open DkLaw

def law : Law :=
  ⟨"B20120142205", "/eli/lta/2012/1422", "BEKH",
   "Lovtidende A 2012 indeholder ingen forskrift med nr. 1422", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120142205
