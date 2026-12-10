import DkLaw.Basic

namespace DkLaw.D.B20060140905
open DkLaw

def law : Law :=
  ⟨"B20060140905", "/eli/lta/2006/1409", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser udstedt i medfør af landdistriktsstøtteloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060140905
