import DkLaw.Basic

namespace DkLaw.D.B20230111105
open DkLaw

def law : Law :=
  ⟨"B20230111105", "/eli/lta/2023/1111", "BEKH",
   "Bekendtgørelse om gruppefritagelse for visse kategorier af forsknings- og udviklingsaftaler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230111105
