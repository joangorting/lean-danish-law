import DkLaw.Basic

namespace DkLaw.D.B19970101405
open DkLaw

def law : Law :=
  ⟨"B19970101405", "/eli/lta/1997/1014", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970101405
