import DkLaw.Basic

namespace DkLaw.D.B20000086405
open DkLaw

def law : Law :=
  ⟨"B20000086405", "/eli/lta/2000/864", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om en fællesordning (pool) til overtagelse af erhvervssygdomsrisici", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000086405
