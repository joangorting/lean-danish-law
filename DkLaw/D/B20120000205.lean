import DkLaw.Basic

namespace DkLaw.D.B20120000205
open DkLaw

def law : Law :=
  ⟨"B20120000205", "/eli/lta/2012/2", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens gennemførelsesforordning om fastsættelse af bilag X og XI til underholdspligtforordningen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120000205
