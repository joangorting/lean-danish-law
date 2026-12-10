import DkLaw.Basic

namespace DkLaw.D.B20230173905
open DkLaw

def law : Law :=
  ⟨"B20230173905", "/eli/lta/2023/1739", "BEKH",
   "Bekendtgørelse om Danmarks Eksport- og Investeringsfonds eksportlåneordning", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230173905
