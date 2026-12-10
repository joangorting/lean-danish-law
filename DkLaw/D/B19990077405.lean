import DkLaw.Basic

namespace DkLaw.D.B19990077405
open DkLaw

def law : Law :=
  ⟨"B19990077405", "/eli/lta/1999/774", "BEKH",
   "Bekendtgørelse om forretningsorden for Politiklagenævnet i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990077405
