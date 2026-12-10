import DkLaw.Basic

namespace DkLaw.D.B19940046503
open DkLaw

def law : Law :=
  ⟨"B19940046503", "/eli/lta/1994/465", "ANDH",
   "Anordning om ophævelse af anordning om visse forholdsregler mod Sydafrika", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940046503
