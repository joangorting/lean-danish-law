import DkLaw.Basic

namespace DkLaw.D.B20190036105
open DkLaw

def law : Law :=
  ⟨"B20190036105", "/eli/lta/2019/361", "BEKH",
   "Bekendtgørelse om Vævsanvendelsesregisteret", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190036105
