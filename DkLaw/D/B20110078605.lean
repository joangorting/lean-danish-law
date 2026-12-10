import DkLaw.Basic

namespace DkLaw.D.B20110078605
open DkLaw

def law : Law :=
  ⟨"B20110078605", "/eli/lta/2011/786", "BEKH",
   "Lovtidende A 2011 indeholder ingen forskrift med nr. 786", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110078605
