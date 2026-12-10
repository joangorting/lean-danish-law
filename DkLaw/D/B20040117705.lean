import DkLaw.Basic

namespace DkLaw.D.B20040117705
open DkLaw

def law : Law :=
  ⟨"B20040117705", "/eli/lta/2004/1177", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselslov for Grønland.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040117705
