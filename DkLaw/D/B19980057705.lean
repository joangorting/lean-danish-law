import DkLaw.Basic

namespace DkLaw.D.B19980057705
open DkLaw

def law : Law :=
  ⟨"B19980057705", "/eli/lta/1998/577", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om rådighed og selvforskyldt ledighed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980057705
