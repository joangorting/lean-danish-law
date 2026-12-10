import DkLaw.Basic

namespace DkLaw.D.B20100060005
open DkLaw

def law : Law :=
  ⟨"B20100060005", "/eli/lta/2010/600", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fakturering af vej-, jord-, kloak- og betonarbejde, murer-, tømrer- og bygningssnedkerarbejde, elektrikerarbejde samt blikkenslager- og VVS-arbejde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100060005
