import DkLaw.Basic

namespace DkLaw.D.B20210050105
open DkLaw

def law : Law :=
  ⟨"B20210050105", "/eli/lta/2021/501", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om tilsætning af vitaminer og mineraler samt visse andre stoffer til fødevarer og om ophævelse af bekendtgørelse om indhold af tran", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210050105
