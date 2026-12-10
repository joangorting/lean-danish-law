import DkLaw.Basic

namespace DkLaw.D.B20190164105
open DkLaw

def law : Law :=
  ⟨"B20190164105", "/eli/lta/2019/1641", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse for Grønland om regulering af gebyrer efter lov for Grønland om udlændinges adgang til opholds- og arbejdstilladelse i anlægsfasen af et storskalaprojekt", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190164105
