import DkLaw.Basic

namespace DkLaw.D.B20130105005
open DkLaw

def law : Law :=
  ⟨"B20130105005", "/eli/lta/2013/1050", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om energimærkning og oplysningspligt vedrørende elektriske lyskilder til husholdningsbrug", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130105005
