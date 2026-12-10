import DkLaw.Basic

namespace DkLaw.D.B20000059705
open DkLaw

def law : Law :=
  ⟨"B20000059705", "/eli/lta/2000/597", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene (sager vedrørende gevinstgivende spilleautomater)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000059705
