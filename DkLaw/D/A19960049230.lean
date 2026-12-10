import DkLaw.Basic

namespace DkLaw.D.A19960049230
open DkLaw

def law : Law :=
  ⟨"A19960049230", "/eli/lta/1996/492", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsoverenskomst mellem Danmark og Tyskland", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19960049230
