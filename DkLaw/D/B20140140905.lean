import DkLaw.Basic

namespace DkLaw.D.B20140140905
open DkLaw

def law : Law :=
  ⟨"B20140140905", "/eli/lta/2014/1409", "BEKH",
   "Bekendtgørelse for Grønland om regulering af gebyrer efter lov for Grønland om udlændinges adgang til opholds- og arbejdstilladelse i anlægsfasen af et storskalaprojekt", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140140905
