import DkLaw.Basic

namespace DkLaw.D.B20250152505
open DkLaw

def law : Law :=
  ⟨"B20250152505", "/eli/lta/2025/1525", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser i lov om CO2-kvoter til Erhvervsstyrelsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250152505
