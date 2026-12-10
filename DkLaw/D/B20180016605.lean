import DkLaw.Basic

namespace DkLaw.D.B20180016605
open DkLaw

def law : Law :=
  ⟨"B20180016605", "/eli/lta/2018/166", "BEKH",
   "Bekendtgørelse om ophævelse af tilskudsordningen til elektricitet produceret i industrielle kraft-varme-værker", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180016605
