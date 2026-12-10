import DkLaw.Basic

namespace DkLaw.D.B20220008405
open DkLaw

def law : Law :=
  ⟨"B20220008405", "/eli/lta/2022/84", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om de særlige krav til sammensætningen af og oplysning om modermælkserstatninger og tilskudsblandinger og for så vidt angår oplysni", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220008405
