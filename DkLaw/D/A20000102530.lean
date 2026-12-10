import DkLaw.Basic

namespace DkLaw.D.A20000102530
open DkLaw

def law : Law :=
  ⟨"A20000102530", "/eli/lta/2000/1025", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsoverenskomst mellem Danmark og Makedonien", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20000102530
