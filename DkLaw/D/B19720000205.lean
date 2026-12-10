import DkLaw.Basic

namespace DkLaw.D.B19720000205
open DkLaw

def law : Law :=
  ⟨"B19720000205", "/eli/lta/1972/2", "BEKH",
   "Bekendtgørelse om det kongelige navnetræk", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720000205
