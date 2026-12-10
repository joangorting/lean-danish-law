import DkLaw.Basic

namespace DkLaw.D.B20250033505
open DkLaw

def law : Law :=
  ⟨"B20250033505", "/eli/lta/2025/335", "BEKH",
   "Bekendtgørelse om delegation af social- og boligministerens beføjelser om tilskud til kommuner vedr. kapacitetsløft af akuttilbud i socialpsykiatrien", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250033505
