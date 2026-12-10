import DkLaw.Basic

namespace DkLaw.D.B20240009805
open DkLaw

def law : Law :=
  ⟨"B20240009805", "/eli/lta/2024/98", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser på Arbejdstilsynets område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240009805
