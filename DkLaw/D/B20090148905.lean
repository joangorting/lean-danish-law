import DkLaw.Basic

namespace DkLaw.D.B20090148905
open DkLaw

def law : Law :=
  ⟨"B20090148905", "/eli/lta/2009/1489", "BEKH",
   "Bekendtgørelse om mindsterenten for perioden 1. januar 2010 – 30. juni 2010", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090148905
