import DkLaw.Basic

namespace DkLaw.D.B20240096905
open DkLaw

def law : Law :=
  ⟨"B20240096905", "/eli/lta/2024/969", "BEKH",
   "Bekendtgørelse om Styrelsen for It og Læring", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240096905
