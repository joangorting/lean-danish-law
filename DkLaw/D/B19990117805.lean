import DkLaw.Basic

namespace DkLaw.D.B19990117805
open DkLaw

def law : Law :=
  ⟨"B19990117805", "/eli/lta/1999/1178", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser på fødevareområdet under Ministeriet for Fødevarer, Landbrug og Fiskeri", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990117805
