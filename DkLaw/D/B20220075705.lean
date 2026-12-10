import DkLaw.Basic

namespace DkLaw.D.B20220075705
open DkLaw

def law : Law :=
  ⟨"B20220075705", "/eli/lta/2022/757", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af heste fra Rumænien", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220075705
