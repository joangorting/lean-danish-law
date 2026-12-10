import DkLaw.Basic

namespace DkLaw.D.B20240001905
open DkLaw

def law : Law :=
  ⟨"B20240001905", "/eli/lta/2024/19", "BEKH",
   "Bekendtgørelse om overførsel af aktiesparekontoen til et andet institut", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240001905
