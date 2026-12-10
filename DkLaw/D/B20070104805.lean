import DkLaw.Basic

namespace DkLaw.D.B20070104805
open DkLaw

def law : Law :=
  ⟨"B20070104805", "/eli/lta/2007/1048", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kommunale og amtskommunale vejbestyrelsers adgang til at udføre anlægs-, drifts- og vedligeholdelsesarbejder på det offentlige vejnet for andre vejbest", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070104805
