import DkLaw.Basic

namespace DkLaw.D.B20070109705
open DkLaw

def law : Law :=
  ⟨"B20070109705", "/eli/lta/2007/1097", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om adgang til elforsyningsnettet m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070109705
