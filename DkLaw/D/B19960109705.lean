import DkLaw.Basic

namespace DkLaw.D.B19960109705
open DkLaw

def law : Law :=
  ⟨"B19960109705", "/eli/lta/1996/1097", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til færdselsloven", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960109705
