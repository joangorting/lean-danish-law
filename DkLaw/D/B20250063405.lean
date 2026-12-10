import DkLaw.Basic

namespace DkLaw.D.B20250063405
open DkLaw

def law : Law :=
  ⟨"B20250063405", "/eli/lta/2025/634", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser efter lov om sikkerhed til søs til Beredskabsstyrelsen og om klageadgang", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250063405
