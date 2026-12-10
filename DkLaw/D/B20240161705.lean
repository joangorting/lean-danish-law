import DkLaw.Basic

namespace DkLaw.D.B20240161705
open DkLaw

def law : Law :=
  ⟨"B20240161705", "/eli/lta/2024/1617", "BEKH",
   "Bekendtgørelse om regulering af gebyr for optagelse af digitalt fingeraftryk i forbindelse med udstedelse af pas", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240161705
