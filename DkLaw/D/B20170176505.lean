import DkLaw.Basic

namespace DkLaw.D.B20170176505
open DkLaw

def law : Law :=
  ⟨"B20170176505", "/eli/lta/2017/1765", "BEKH",
   "Bekendtgørelse for Grønland om regulering af gebyrer efter lov for Grønland om udlændinges adgang til opholds- og arbejdstilladelse i anlægsfasen af et storskalaprojekt", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170176505
