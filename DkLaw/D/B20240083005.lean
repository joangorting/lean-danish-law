import DkLaw.Basic

namespace DkLaw.D.B20240083005
open DkLaw

def law : Law :=
  ⟨"B20240083005", "/eli/lta/2024/830", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om afgrænsning af oplande til søer med krav om skærpede fosforlofter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240083005
