import DkLaw.Basic

namespace DkLaw.D.B20230037205
open DkLaw

def law : Law :=
  ⟨"B20230037205", "/eli/lta/2023/372", "BEKH",
   "Bekendtgørelse om godkendelse af et nyt flag for DanPilot", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230037205
