import DkLaw.Basic

namespace DkLaw.D.B20120087205
open DkLaw

def law : Law :=
  ⟨"B20120087205", "/eli/lta/2012/872", "BEKH",
   "Bekendtgørelse om anvendelse af aftale af 1. juni 2010 mellem Kongeriget Danmark og Den Internationale Straffedomstol om fuldbyrdelse af straffe idømt af Den Internationale Straffedomstol", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120087205
