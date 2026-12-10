import DkLaw.Basic

namespace DkLaw.D.B20230012305
open DkLaw

def law : Law :=
  ⟨"B20230012305", "/eli/lta/2023/123", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser vedrørende lov om erhvervsfremme", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230012305
