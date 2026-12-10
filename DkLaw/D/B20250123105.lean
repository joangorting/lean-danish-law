import DkLaw.Basic

namespace DkLaw.D.B20250123105
open DkLaw

def law : Law :=
  ⟨"B20250123105", "/eli/lta/2025/1231", "BEKH",
   "Bekendtgørelse om delegation af social- og boligministerens beføjelser vedr. opkvalificering af tilsynskonsulenter i socialtilsynene", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250123105
