import DkLaw.Basic

namespace DkLaw.D.B19991081505
open DkLaw

def law : Law :=
  ⟨"B19991081505", "/eli/retsinfo/1999/10815", "BEKH",
   "Teknisk forskrift om ophævelse af visse tekniske forskrifter om radioudstyr i skibe m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19991081505
