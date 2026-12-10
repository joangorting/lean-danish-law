import DkLaw.Basic

namespace DkLaw.D.B19960026005
open DkLaw

def law : Law :=
  ⟨"B19960026005", "/eli/lta/1996/260", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser på mejeriområdet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960026005
