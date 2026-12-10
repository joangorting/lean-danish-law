import DkLaw.Basic

namespace DkLaw.D.B20060003205
open DkLaw

def law : Law :=
  ⟨"B20060003205", "/eli/lta/2006/32", "BEKH",
   "Bekendtgørelse om hvileperiode og fridøgn i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060003205
