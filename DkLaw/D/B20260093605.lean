import DkLaw.Basic

namespace DkLaw.D.B20260093605
open DkLaw

def law : Law :=
  ⟨"B20260093605", "/eli/lta/2026/936", "BEKH",
   "Bekendtgørelse om delegation af visse af ministeren for samfundssikkerhed og beredskabs beføjelser i medfør af CER-loven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260093605
