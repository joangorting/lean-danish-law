import DkLaw.Basic

namespace DkLaw.D.B20180077105
open DkLaw

def law : Law :=
  ⟨"B20180077105", "/eli/lta/2018/771", "BEKH",
   "Bekendtgørelse om uddannelsen til professionsbachelor i natur- og kulturformidling", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180077105
