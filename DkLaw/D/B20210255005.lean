import DkLaw.Basic

namespace DkLaw.D.B20210255005
open DkLaw

def law : Law :=
  ⟨"B20210255005", "/eli/lta/2021/2550", "BEKH",
   "Bekendtgørelse om undtagelse af udgifter til indfrielse af indefrossen feriepengeforpligtelse på Forsvarsministeriets område fra delloftet for driftsudgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210255005
