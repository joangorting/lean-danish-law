import DkLaw.Basic

namespace DkLaw.D.B20110117705
open DkLaw

def law : Law :=
  ⟨"B20110117705", "/eli/lta/2011/1177", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om dagpenge under aktivering og dagpengesatser til ledige medlemmer under 25 år", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110117705
