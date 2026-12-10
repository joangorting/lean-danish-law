import DkLaw.Basic

namespace DkLaw.D.B19920011805
open DkLaw

def law : Law :=
  ⟨"B19920011805", "/eli/lta/1992/118", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oprettelse af stillinger som kordegn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920011805
