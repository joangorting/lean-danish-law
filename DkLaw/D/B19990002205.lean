import DkLaw.Basic

namespace DkLaw.D.B19990002205
open DkLaw

def law : Law :=
  ⟨"B19990002205", "/eli/lta/1999/22", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990002205
