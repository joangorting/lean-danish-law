import DkLaw.Basic

namespace DkLaw.D.B20180124605
open DkLaw

def law : Law :=
  ⟨"B20180124605", "/eli/lta/2018/1246", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens delegerede forordning om indsættelse af et nyt bilag I og II i den omarbejdede Bruxelles I-forordning og af ændringer til bilag til Luganokonventionen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180124605
