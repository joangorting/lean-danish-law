import DkLaw.Basic

namespace DkLaw.D.B20230138305
open DkLaw

def law : Law :=
  ⟨"B20230138305", "/eli/lta/2023/1383", "BEKH",
   "Bekendtgørelse om pligt til opbevaring af bilag i et digitalt bogføringssystem", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230138305
