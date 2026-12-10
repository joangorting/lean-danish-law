import DkLaw.Basic

namespace DkLaw.D.B20070122105
open DkLaw

def law : Law :=
  ⟨"B20070122105", "/eli/lta/2007/1221", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse af tjenestemænd i lønramme 1-35 i politiet", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070122105
