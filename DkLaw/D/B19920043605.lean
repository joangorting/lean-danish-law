import DkLaw.Basic

namespace DkLaw.D.B19920043605
open DkLaw

def law : Law :=
  ⟨"B19920043605", "/eli/lta/1992/436", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gebyr og afgift for tilladelser efter lov om dyreforsøg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920043605
