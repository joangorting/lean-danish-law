import DkLaw.Basic

namespace DkLaw.D.B19910025903
open DkLaw

def law : Law :=
  ⟨"B19910025903", "/eli/lta/1991/259", "ANDH",
   "Anordning om ophævelse af anordning om lurmærkning af smør", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910025903
