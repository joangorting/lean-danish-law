import DkLaw.Basic

namespace DkLaw.D.B19970106005
open DkLaw

def law : Law :=
  ⟨"B19970106005", "/eli/lta/1997/1060", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gebyr for næringsbrev og for alkoholbevilling", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970106005
