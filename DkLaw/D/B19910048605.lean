import DkLaw.Basic

namespace DkLaw.D.B19910048605
open DkLaw

def law : Law :=
  ⟨"B19910048605", "/eli/lta/1991/486", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udbetaling af dagpenge til søfarende i udlandet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910048605
