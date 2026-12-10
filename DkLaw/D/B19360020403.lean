import DkLaw.Basic

namespace DkLaw.D.B19360020403
open DkLaw

def law : Law :=
  ⟨"B19360020403", "/eli/lta/1936/204", "ANDH",
   "Anordning om indrømmelse af Fortrinsret ved Ansøgning om Patent", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19360020403
