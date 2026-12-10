import DkLaw.Basic

namespace DkLaw.D.B20230088705
open DkLaw

def law : Law :=
  ⟨"B20230088705", "/eli/lta/2023/887", "BEKH",
   "Bekendtgørelse for Færøerne om betaling for ophold i Færøerne Arrest", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230088705
