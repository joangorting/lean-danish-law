import DkLaw.Basic

namespace DkLaw.D.B19960036505
open DkLaw

def law : Law :=
  ⟨"B19960036505", "/eli/lta/1996/365", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om EF-coassurancevirksomhed", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960036505
