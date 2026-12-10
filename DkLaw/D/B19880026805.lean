import DkLaw.Basic

namespace DkLaw.D.B19880026805
open DkLaw

def law : Law :=
  ⟨"B19880026805", "/eli/lta/1988/268", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oprettelse af et Handelsministeriets Licenskontor", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880026805
