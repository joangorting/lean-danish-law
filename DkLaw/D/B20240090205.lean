import DkLaw.Basic

namespace DkLaw.D.B20240090205
open DkLaw

def law : Law :=
  ⟨"B20240090205", "/eli/lta/2024/902", "BEKH",
   "Bekendtgørelse om afgrænsning af oplande til nitratfølsomme habitatnaturtyper i Natura 2000-områder", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240090205
