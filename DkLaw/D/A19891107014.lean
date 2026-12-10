import DkLaw.Basic

namespace DkLaw.D.A19891107014
open DkLaw

def law : Law :=
  ⟨"A19891107014", "/eli/retsinfo/1989/11070", "DSKH",
   "Datasammenskrivning af lov om opførelse af et sindssygehospital og en dertil knyttet sikringsanstalt på Sjælland. (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "43" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19891107014
