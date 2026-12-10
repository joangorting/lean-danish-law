import DkLaw.Basic

namespace DkLaw.D.B20180126605
open DkLaw

def law : Law :=
  ⟨"B20180126605", "/eli/lta/2018/1266", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udnyttelse af tv-rettigheder til begivenheder af væsentlig samfundsmæssig interesse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180126605
