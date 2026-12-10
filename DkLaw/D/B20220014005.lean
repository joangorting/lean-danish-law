import DkLaw.Basic

namespace DkLaw.D.B20220014005
open DkLaw

def law : Law :=
  ⟨"B20220014005", "/eli/lta/2022/140", "BEKH",
   "Bekendtgørelse om indsættelse af bilag 6 og 7 til lov om Den Europæiske Menneskerettighedskonvention", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220014005
