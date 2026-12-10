import DkLaw.Basic

namespace DkLaw.D.B20020963905
open DkLaw

def law : Law :=
  ⟨"B20020963905", "/eli/retsinfo/2002/9639", "BEKH",
   "Teknisk forskrift om lastning og losning af bulkskibe", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020963905
