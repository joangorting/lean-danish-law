import DkLaw.Basic

namespace DkLaw.D.B19890054405
open DkLaw

def law : Law :=
  ⟨"B19890054405", "/eli/lta/1989/544", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Isbrydningsrådet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890054405
