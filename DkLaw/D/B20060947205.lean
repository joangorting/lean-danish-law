import DkLaw.Basic

namespace DkLaw.D.B20060947205
open DkLaw

def law : Law :=
  ⟨"B20060947205", "/eli/retsinfo/2006/9472", "BEKH",
   "Teknisk forskrift om ophævelse af teknisk forskrift om transport af farligt gods i skibe (Ændring af IMDG-koden)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060947205
