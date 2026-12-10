import DkLaw.Basic

namespace DkLaw.D.B20020095605
open DkLaw

def law : Law :=
  ⟨"B20020095605", "/eli/lta/2002/956", "BEKH",
   "Bekendtgørelse om ændring af bilag til lov om tilbagelevering af kulturgoder, som ulovligt er fjernet fra et EU-medlemslands område m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020095605
