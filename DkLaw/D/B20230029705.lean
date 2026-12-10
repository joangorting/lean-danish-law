import DkLaw.Basic

namespace DkLaw.D.B20230029705
open DkLaw

def law : Law :=
  ⟨"B20230029705", "/eli/lta/2023/297", "BEKH",
   "Bekendtgørelse om korrigering af præmiesatsen i forsikringsordningen for private arbejdsgivere for årene 2021 og 2022 og præmierne i forsikringsordningen for selvstændige erhvervsdrivende i perioderne", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230029705
