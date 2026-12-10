import DkLaw.Basic

namespace DkLaw.D.B19950097105
open DkLaw

def law : Law :=
  ⟨"B19950097105", "/eli/lta/1995/971", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950097105
