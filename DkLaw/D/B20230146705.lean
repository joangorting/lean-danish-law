import DkLaw.Basic

namespace DkLaw.D.B20230146705
open DkLaw

def law : Law :=
  ⟨"B20230146705", "/eli/lta/2023/1467", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til ophold i særlige dagtilbud og særlige klubtilbud til børn og unge med betydelig og varigt nedsat fysisk eller psykisk funktionsevne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230146705
