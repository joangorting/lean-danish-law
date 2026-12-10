import DkLaw.Basic

namespace DkLaw.D.B19970087205
open DkLaw

def law : Law :=
  ⟨"B19970087205", "/eli/lta/1997/872", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om farvning af gas- og dieselolie", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970087205
