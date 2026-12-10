import DkLaw.Basic

namespace DkLaw.D.B18920018705
open DkLaw

def law : Law :=
  ⟨"B18920018705", "/eli/lta/1892/187", "BEKH",
   "Bekendtgørelse hvorved Bestemmelserne om det almindelige danske Handelsflag indskærpes.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18920018705
