import DkLaw.Basic

namespace DkLaw.D.B20000075105
open DkLaw

def law : Law :=
  ⟨"B20000075105", "/eli/lta/2000/751", "BEKH",
   "Bekendtgørelse om ophævelse af visse forskrifter på fødevareområdet under Ministeriet for Fødevarer, Landbrug og Fiskeri", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000075105
