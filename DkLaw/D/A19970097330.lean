import DkLaw.Basic

namespace DkLaw.D.A19970097330
open DkLaw

def law : Law :=
  ⟨"A19970097330", "/eli/lta/1997/973", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsoverenskomst mellem Kongeriget Danmark og De Forenede Mexicanske Stater", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970097330
