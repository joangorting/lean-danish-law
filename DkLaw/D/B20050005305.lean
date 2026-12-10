import DkLaw.Basic

namespace DkLaw.D.B20050005305
open DkLaw

def law : Law :=
  ⟨"B20050005305", "/eli/lta/2005/53", "BEKH",
   "Bekendtgørelse for Grønland om afgrænsning af værdipapirer omfattet af flere aktivgrupper", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050005305
