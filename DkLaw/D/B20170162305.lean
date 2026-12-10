import DkLaw.Basic

namespace DkLaw.D.B20170162305
open DkLaw

def law : Law :=
  ⟨"B20170162305", "/eli/lta/2017/1623", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om visse vindmøller, der nettilsluttes fra den 1. september 2010", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170162305
