import DkLaw.Basic

namespace DkLaw.D.B19870015205
open DkLaw

def law : Law :=
  ⟨"B19870015205", "/eli/lta/1987/152", "BEKH",
   "Bekendtgørelse om autorisation af et ritual for kirkeindvielse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870015205
