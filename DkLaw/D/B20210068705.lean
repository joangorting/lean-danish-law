import DkLaw.Basic

namespace DkLaw.D.B20210068705
open DkLaw

def law : Law :=
  ⟨"B20210068705", "/eli/lta/2021/687", "BEKH",
   "Bekendtgørelse om behandlingen af indberetninger fra whistleblowerordninger ved Tilsynet med told- og skatteforvaltningens it-område", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210068705
