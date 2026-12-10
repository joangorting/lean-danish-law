import DkLaw.Basic

namespace DkLaw.D.B20250078005
open DkLaw

def law : Law :=
  ⟨"B20250078005", "/eli/lta/2025/780", "BEKH",
   "Bekendtgørelse om tilfælde, hvor udbetalte erstatninger for tab af erhvervsevne ikke har indflydelse på retten til kontanthjælp", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250078005
