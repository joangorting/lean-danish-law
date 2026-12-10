import DkLaw.Basic

namespace DkLaw.D.B20070155405
open DkLaw

def law : Law :=
  ⟨"B20070155405", "/eli/lta/2007/1554", "BEKH",
   "Bekendtgørelse om formueoversigten i uskiftet bo", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070155405
