import DkLaw.Basic

namespace DkLaw.D.B20210146805
open DkLaw

def law : Law :=
  ⟨"B20210146805", "/eli/lta/2021/1468", "BEKH",
   "Bekendtgørelse om fastsættelse af det statsgaranterede udskrivningsgrundlag for kommunerne for 2022", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210146805
