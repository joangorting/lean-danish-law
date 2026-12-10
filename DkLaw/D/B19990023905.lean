import DkLaw.Basic

namespace DkLaw.D.B19990023905
open DkLaw

def law : Law :=
  ⟨"B19990023905", "/eli/lta/1999/239", "BEKH",
   "Bekendtgørelse om anstaltsophold i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990023905
