import DkLaw.Basic

namespace DkLaw.D.B19930073003
open DkLaw

def law : Law :=
  ⟨"B19930073003", "/eli/lta/1993/730", "ANDH",
   "Anordning om ophævelse af anordning om visse forholdsregler mod Haiti", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930073003
