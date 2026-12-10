import DkLaw.Basic

namespace DkLaw.D.B20110000305
open DkLaw

def law : Law :=
  ⟨"B20110000305", "/eli/lta/2011/3", "BEKH",
   "Bekendtgørelse om ophævelse af gasreglementets afsnit C-11 bestemmelser for autoriserede VVS-installatørers servicearbejde på gasinstallationer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110000305
