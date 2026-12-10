import DkLaw.Basic

namespace DkLaw.D.B20210242805
open DkLaw

def law : Law :=
  ⟨"B20210242805", "/eli/lta/2021/2428", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om omgang m.v. med visse stoffer og produkter hvis indhold kan anvendes som lægemidler til dyr", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210242805
