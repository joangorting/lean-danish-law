import DkLaw.Basic

namespace DkLaw.D.B20060079705
open DkLaw

def law : Law :=
  ⟨"B20060079705", "/eli/lta/2006/797", "BEKH",
   "Bekendtgørelse for Grønland om mærkning m.v. af fødevarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060079705
