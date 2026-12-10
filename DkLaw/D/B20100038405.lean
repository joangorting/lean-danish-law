import DkLaw.Basic

namespace DkLaw.D.B20100038405
open DkLaw

def law : Law :=
  ⟨"B20100038405", "/eli/lta/2010/384", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza i Brenderup på Fyn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100038405
