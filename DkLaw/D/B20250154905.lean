import DkLaw.Basic

namespace DkLaw.D.B20250154905
open DkLaw

def law : Law :=
  ⟨"B20250154905", "/eli/lta/2025/1549", "BEKH",
   "Bekendtgørelse om vederlag til hegnsynet og vurderingsmænd efter mark- og vejfredsloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250154905
