import DkLaw.Basic

namespace DkLaw.D.B20000105705
open DkLaw

def law : Law :=
  ⟨"B20000105705", "/eli/lta/2000/1057", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000105705
