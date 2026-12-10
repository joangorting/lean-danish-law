import DkLaw.Basic

namespace DkLaw.D.B19990030605
open DkLaw

def law : Law :=
  ⟨"B19990030605", "/eli/lta/1999/306", "BEKH",
   "Bekendtgørelse om Det Kongelige Akademi for de Skønne Kunster.", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990030605
