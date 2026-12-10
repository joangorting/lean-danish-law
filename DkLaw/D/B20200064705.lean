import DkLaw.Basic

namespace DkLaw.D.B20200064705
open DkLaw

def law : Law :=
  ⟨"B20200064705", "/eli/lta/2020/647", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kommunens tilskud til brug for klubtilbud og andre socialpædagogiske fritidstilbud til større børn og unge", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200064705
