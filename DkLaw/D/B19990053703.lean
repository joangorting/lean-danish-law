import DkLaw.Basic

namespace DkLaw.D.B19990053703
open DkLaw

def law : Law :=
  ⟨"B19990053703", "/eli/lta/1999/537", "ANDH",
   "Anordning om ophævelse af anordninger om visse forholdsregler mod Libyen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990053703
