import DkLaw.Basic

namespace DkLaw.D.B19991043405
open DkLaw

def law : Law :=
  ⟨"B19991043405", "/eli/retsinfo/1999/10434", "BEKH",
   "Teknisk forskrift om anvendelse af lov om sikkerhed til søs på udenlandske skibe", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19991043405
