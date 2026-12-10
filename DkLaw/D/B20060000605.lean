import DkLaw.Basic

namespace DkLaw.D.B20060000605
open DkLaw

def law : Law :=
  ⟨"B20060000605", "/eli/lta/2006/6", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om radiostationer og radiotjeneste i skibe og bekendtgørelse om radioanlæg i skibe i indenrigs fart, der befordrer passagerer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060000605
