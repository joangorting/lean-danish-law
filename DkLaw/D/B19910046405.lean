import DkLaw.Basic

namespace DkLaw.D.B19910046405
open DkLaw

def law : Law :=
  ⟨"B19910046405", "/eli/lta/1991/464", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udenlandske aktieselskabers og anpartsselskabers adgang til at oprette filialer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910046405
