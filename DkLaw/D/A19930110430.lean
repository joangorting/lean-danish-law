import DkLaw.Basic

namespace DkLaw.D.A19930110430
open DkLaw

def law : Law :=
  ⟨"A19930110430", "/eli/lta/1993/1104", "LOVH",
   "Lov om tilbagelevering af kulturgoder, som ulovligt er fjernet fra et EU-medlemslands område m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19930110430
