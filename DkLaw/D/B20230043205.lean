import DkLaw.Basic

namespace DkLaw.D.B20230043205
open DkLaw

def law : Law :=
  ⟨"B20230043205", "/eli/lta/2023/432", "BEKH",
   "Bekendtgørelse om afgørelse i visse sager om aktindsigt på Uddannelses- og Forskningsministeriets område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230043205
