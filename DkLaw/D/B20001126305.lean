import DkLaw.Basic

namespace DkLaw.D.B20001126305
open DkLaw

def law : Law :=
  ⟨"B20001126305", "/eli/retsinfo/2000/11263", "BEKH",
   "Teknisk forskrift om ophævelse af visse tekniske forskrifter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20001126305
