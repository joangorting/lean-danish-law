import DkLaw.Basic

namespace DkLaw.D.B20240099005
open DkLaw

def law : Law :=
  ⟨"B20240099005", "/eli/lta/2024/990", "BEKH",
   "Bekendtgørelse om leveringspligt for fællesstatslige ydelser og systemer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240099005
