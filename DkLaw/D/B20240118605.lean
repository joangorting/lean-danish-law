import DkLaw.Basic

namespace DkLaw.D.B20240118605
open DkLaw

def law : Law :=
  ⟨"B20240118605", "/eli/lta/2024/1186", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi gældende for 2025", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240118605
