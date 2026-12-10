import DkLaw.Basic

namespace DkLaw.D.B19860099005
open DkLaw

def law : Law :=
  ⟨"B19860099005", "/eli/lta/1986/990", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilsætning af næringsstoffer til hvedemel, rugmel og havregryn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860099005
