import DkLaw.Basic

namespace DkLaw.D.B20200057105
open DkLaw

def law : Law :=
  ⟨"B20200057105", "/eli/lta/2020/571", "BEKH",
   "Bekendtgørelse om prioritering af ansøgninger om støtte til midlertidig privat oplagring af ost", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200057105
