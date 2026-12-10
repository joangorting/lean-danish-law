import DkLaw.Basic

namespace DkLaw.D.B19991043205
open DkLaw

def law : Law :=
  ⟨"B19991043205", "/eli/retsinfo/1999/10432", "BEKH",
   "Teknisk forskrift om ophævelse af teknisk forskrift om uddannelse af sliskebesætninger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19991043205
