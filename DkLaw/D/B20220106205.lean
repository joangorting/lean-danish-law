import DkLaw.Basic

namespace DkLaw.D.B20220106205
open DkLaw

def law : Law :=
  ⟨"B20220106205", "/eli/lta/2022/1062", "BEKH",
   "Bekendtgørelse om fastsættelse af det statsgaranterede udskrivningsgrundlag for kommunerne for 2023", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220106205
