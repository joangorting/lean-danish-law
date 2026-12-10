import DkLaw.Basic

namespace DkLaw.D.B19900048105
open DkLaw

def law : Law :=
  ⟨"B19900048105", "/eli/lta/1990/481", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse af tjenestemænd i lønramme 1-35 i Boligministeriet", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900048105
