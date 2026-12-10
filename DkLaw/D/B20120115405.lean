import DkLaw.Basic

namespace DkLaw.D.B20120115405
open DkLaw

def law : Law :=
  ⟨"B20120115405", "/eli/lta/2012/1154", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om energimærkning og oplysningspligt vedrørende klimaanlæg til husholdningsbrug", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120115405
