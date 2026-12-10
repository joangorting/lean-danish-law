import DkLaw.Basic

namespace DkLaw.D.B20050089005
open DkLaw

def law : Law :=
  ⟨"B20050089005", "/eli/lta/2005/890", "BEKH",
   "Bekendtgørelse for Grønland om materialer og genstande bestemt til kontakt med fødevarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050089005
