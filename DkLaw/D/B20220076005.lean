import DkLaw.Basic

namespace DkLaw.D.B20220076005
open DkLaw

def law : Law :=
  ⟨"B20220076005", "/eli/lta/2022/760", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om erhvervsuddannelsen til skibsmekaniker", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220076005
