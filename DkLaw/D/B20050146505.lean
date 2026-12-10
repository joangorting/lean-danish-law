import DkLaw.Basic

namespace DkLaw.D.B20050146505
open DkLaw

def law : Law :=
  ⟨"B20050146505", "/eli/lta/2005/1465", "BEKH",
   "Bekendtgørelse om sammensætning og opgaver for det rådgivende udvalg for specialeplanlægning i sygehusvæsenet", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050146505
