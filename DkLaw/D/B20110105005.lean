import DkLaw.Basic

namespace DkLaw.D.B20110105005
open DkLaw

def law : Law :=
  ⟨"B20110105005", "/eli/lta/2011/1050", "BEKH",
   "Bekendtgørelse om takster for lodsninger foretaget af det statslige lodsvæsen", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110105005
