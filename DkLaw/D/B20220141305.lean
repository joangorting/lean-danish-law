import DkLaw.Basic

namespace DkLaw.D.B20220141305
open DkLaw

def law : Law :=
  ⟨"B20220141305", "/eli/lta/2022/1413", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om de særlige krav til sammensætning af og oplysning om kosterstatning til vægtkontrol", "Kosterstatningsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220141305
