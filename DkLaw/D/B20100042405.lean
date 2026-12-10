import DkLaw.Basic

namespace DkLaw.D.B20100042405
open DkLaw

def law : Law :=
  ⟨"B20100042405", "/eli/lta/2010/424", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kommunalbestyrelsens afgivelse af oplysninger om helårsbeboelse i sommerhusområder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100042405
