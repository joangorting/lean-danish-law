import DkLaw.Basic

namespace DkLaw.D.B20100124705
open DkLaw

def law : Law :=
  ⟨"B20100124705", "/eli/lta/2010/1247", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om aktiebaserede investeringsforeningers oplysningspligt og administration af 25 pct.-reglen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100124705
