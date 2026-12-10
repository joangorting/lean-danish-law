import DkLaw.Basic

namespace DkLaw.D.B20240173405
open DkLaw

def law : Law :=
  ⟨"B20240173405", "/eli/lta/2024/1734", "BEKH",
   "Bekendtgørelse om kommuners deltagelse i visse CO2-fangstaktiviteter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240173405
