import DkLaw.Basic

namespace DkLaw.D.B19950009205
open DkLaw

def law : Law :=
  ⟨"B19950009205", "/eli/lta/1995/92", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om barselorlov m.v. til søfarende", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950009205
