import DkLaw.Basic

namespace DkLaw.D.B20260068805
open DkLaw

def law : Law :=
  ⟨"B20260068805", "/eli/lta/2026/688", "BEKH",
   "Bekendtgørelse om gruppefritagelse for visse kategorier af teknologioverførselsaftaler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260068805
